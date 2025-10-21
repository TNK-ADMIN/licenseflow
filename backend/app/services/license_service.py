import secrets
import base64
import hashlib
import hmac
from datetime import datetime, timedelta
from typing import Optional, List
from sqlalchemy.orm import Session
from app.models import License, ActivationLog, User
from app.schemas import LicenseCreate, LicenseActivateRequest, LicenseActivateResponse
from app.core.security import create_license_token
from app.core.config import settings

class LicenseService:
    def __init__(self, db: Session):
        self.db = db
    
    def generate_license_key(self, product_id: str, user_id: str = None) -> str:
        """Generate a human-friendly license key with checksum."""
        # Generate random payload
        random_bytes = secrets.token_bytes(10)  # 80 bits
        payload = base64.b32encode(random_bytes).decode('ascii').rstrip('=')
        
        # Create checksum
        checksum_data = f"{product_id}:{user_id or 'none'}:{datetime.utcnow().isoformat()}"
        checksum = hashlib.sha256(checksum_data.encode()).hexdigest()[:4].upper()
        
        # Format: PRO-XXXXXXXXXX-XXXX
        license_key = f"PRO-{payload}-{checksum}"
        
        return license_key
    
    def create_license(self, license_data: LicenseCreate) -> License:
        """Create a new license."""
        license_key = self.generate_license_key(
            str(license_data.product_id), 
            str(license_data.user_id) if license_data.user_id else None
        )
        
        # Ensure unique license key
        while self.db.query(License).filter(License.license_key == license_key).first():
            license_key = self.generate_license_key(
                str(license_data.product_id), 
                str(license_data.user_id) if license_data.user_id else None
            )
        
        license = License(
            license_key=license_key,
            product_id=license_data.product_id,
            order_id=license_data.order_id,
            user_id=license_data.user_id,
            type=license_data.type,
            max_activations=license_data.max_activations,
            valid_until=license_data.valid_until,
            meta=license_data.meta
        )
        
        self.db.add(license)
        self.db.commit()
        self.db.refresh(license)
        
        return license
    
    def activate_license(self, request: LicenseActivateRequest, ip: str, user_agent: str) -> LicenseActivateResponse:
        """Activate a license for a device."""
        # Find license
        license = self.db.query(License).filter(License.license_key == request.license_key).first()
        
        if not license:
            self._log_activation(None, request.fingerprint, ip, user_agent, False, "License not found")
            return LicenseActivateResponse(ok=False, error="License not found")
        
        # Check if license is active
        if license.status != "active":
            self._log_activation(license.id, request.fingerprint, ip, user_agent, False, f"License status: {license.status}")
            return LicenseActivateResponse(ok=False, error=f"License is {license.status}")
        
        # Check if license is expired
        if license.valid_until and license.valid_until < datetime.utcnow():
            self._log_activation(license.id, request.fingerprint, ip, user_agent, False, "License expired")
            return LicenseActivateResponse(ok=False, error="License expired")
        
        # Check activation limits
        bound_devices = license.bound_devices_json or []
        
        if request.fingerprint in bound_devices:
            # Device already bound, allow activation
            token = create_license_token(str(license.id), license.license_key)
            self._log_activation(license.id, request.fingerprint, ip, user_agent, True, "Reactivation successful")
            
            return LicenseActivateResponse(
                ok=True,
                token=token,
                expires_at=datetime.utcnow() + timedelta(days=30),
                features=license.meta.get("features", {})
            )
        
        if len(bound_devices) >= license.max_activations:
            self._log_activation(license.id, request.fingerprint, ip, user_agent, False, "Activation limit reached")
            return LicenseActivateResponse(ok=False, error="Activation limit reached")
        
        # Add device to bound devices
        bound_devices.append(request.fingerprint)
        license.bound_devices_json = bound_devices
        license.activations_count = len(bound_devices)
        
        self.db.commit()
        
        # Create license token
        token = create_license_token(str(license.id), license.license_key)
        
        # Log successful activation
        self._log_activation(license.id, request.fingerprint, ip, user_agent, True, "Activation successful")
        
        return LicenseActivateResponse(
            ok=True,
            token=token,
            expires_at=datetime.utcnow() + timedelta(days=30),
            features=license.meta.get("features", {})
        )
    
    def validate_license(self, license_key: str = None, token: str = None) -> dict:
        """Validate a license key or token."""
        if token:
            try:
                from app.core.security import verify_token
                payload = verify_token(token)
                license_id = payload.get("sub")
                license = self.db.query(License).filter(License.id == license_id).first()
                
                if not license or license.status != "active":
                    return {"valid": False, "error": "Invalid or inactive license"}
                
                if license.valid_until and license.valid_until < datetime.utcnow():
                    return {"valid": False, "error": "License expired"}
                
                return {
                    "valid": True,
                    "license_key": license.license_key,
                    "expires_at": license.valid_until,
                    "features": license.meta.get("features", {})
                }
            except Exception as e:
                return {"valid": False, "error": "Invalid token"}
        
        if license_key:
            license = self.db.query(License).filter(License.license_key == license_key).first()
            
            if not license or license.status != "active":
                return {"valid": False, "error": "Invalid or inactive license"}
            
            if license.valid_until and license.valid_until < datetime.utcnow():
                return {"valid": False, "error": "License expired"}
            
            return {
                "valid": True,
                "license_key": license.license_key,
                "expires_at": license.valid_until,
                "features": license.meta.get("features", {})
            }
        
        return {"valid": False, "error": "No license key or token provided"}
    
    def revoke_license(self, license_id: str) -> bool:
        """Revoke a license."""
        license = self.db.query(License).filter(License.id == license_id).first()
        if not license:
            return False
        
        license.status = "revoked"
        self.db.commit()
        return True
    
    def get_user_licenses(self, user_id: str) -> List[License]:
        """Get all licenses for a user."""
        return self.db.query(License).filter(License.user_id == user_id).all()
    
    def _log_activation(self, license_id: str, fingerprint: str, ip: str, user_agent: str, success: bool, message: str):
        """Log an activation attempt."""
        log = ActivationLog(
            license_id=license_id,
            device_fingerprint=fingerprint,
            ip=ip,
            user_agent=user_agent,
            success=success,
            message=message
        )
        self.db.add(log)
        self.db.commit()
