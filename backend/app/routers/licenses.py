from fastapi import APIRouter, Depends, HTTPException, Request
from sqlalchemy.orm import Session
from typing import List
from app.database import get_db
from app.models import User, License
from app.schemas import (
    LicenseActivateRequest, LicenseActivateResponse, 
    LicenseValidateRequest, LicenseValidateResponse,
    License as LicenseSchema, ActivationLog
)
from app.services.license_service import LicenseService
from app.routers.auth import get_current_user

router = APIRouter()

@router.post("/activate", response_model=LicenseActivateResponse)
async def activate_license(
    request: LicenseActivateRequest,
    http_request: Request,
    db: Session = Depends(get_db)
):
    """Activate a license for a device."""
    license_service = LicenseService(db)
    
    # Get client IP and user agent
    ip = http_request.client.host
    user_agent = http_request.headers.get("user-agent", "")
    
    return license_service.activate_license(request, ip, user_agent)

@router.post("/validate", response_model=LicenseValidateResponse)
async def validate_license(
    request: LicenseValidateRequest,
    db: Session = Depends(get_db)
):
    """Validate a license key or token."""
    license_service = LicenseService(db)
    result = license_service.validate_license(request.license_key, request.token)
    
    return LicenseValidateResponse(**result)

@router.get("/my-licenses", response_model=List[LicenseSchema])
async def get_my_licenses(
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get current user's licenses."""
    license_service = LicenseService(db)
    licenses = license_service.get_user_licenses(str(current_user.id))
    return licenses

@router.get("/{license_id}/activations", response_model=List[ActivationLog])
async def get_license_activations(
    license_id: str,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get activation logs for a specific license."""
    # Check if user owns this license
    license = db.query(License).filter(
        License.id == license_id,
        License.user_id == current_user.id
    ).first()
    
    if not license:
        raise HTTPException(status_code=404, detail="License not found")
    
    return license.activation_logs
