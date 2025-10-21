from pydantic import BaseModel, EmailStr
from typing import Optional, List, Dict, Any
from datetime import datetime
from uuid import UUID

# User schemas
class UserBase(BaseModel):
    email: EmailStr
    name: str

class UserCreate(UserBase):
    password: str

class UserUpdate(BaseModel):
    name: Optional[str] = None
    email: Optional[EmailStr] = None

class User(UserBase):
    id: UUID
    role: str
    is_active: bool
    created_at: datetime
    last_login: Optional[datetime] = None
    
    class Config:
        from_attributes = True

# Product schemas
class ProductBase(BaseModel):
    name: str
    description: Optional[str] = None
    price_cents: int
    currency: str = "USD"
    sku: str
    features_json: Dict[str, Any] = {}

class ProductCreate(ProductBase):
    slug: str

class ProductUpdate(BaseModel):
    name: Optional[str] = None
    description: Optional[str] = None
    price_cents: Optional[int] = None
    features_json: Optional[Dict[str, Any]] = None
    is_active: Optional[bool] = None

class Product(ProductBase):
    id: UUID
    slug: str
    is_active: bool
    created_at: datetime
    
    class Config:
        from_attributes = True

# Order schemas
class OrderBase(BaseModel):
    product_id: UUID
    amount_cents: int
    currency: str = "USD"

class OrderCreate(OrderBase):
    pass

class Order(OrderBase):
    id: UUID
    user_id: UUID
    status: str
    stripe_payment_id: Optional[str] = None
    stripe_session_id: Optional[str] = None
    created_at: datetime
    updated_at: Optional[datetime] = None
    
    class Config:
        from_attributes = True

# License schemas
class LicenseBase(BaseModel):
    product_id: UUID
    type: str = "perpetual"
    max_activations: int = 1
    valid_until: Optional[datetime] = None
    meta: Dict[str, Any] = {}

class LicenseCreate(LicenseBase):
    user_id: Optional[UUID] = None
    order_id: Optional[UUID] = None

class LicenseUpdate(BaseModel):
    status: Optional[str] = None
    valid_until: Optional[datetime] = None
    max_activations: Optional[int] = None
    meta: Optional[Dict[str, Any]] = None

class License(LicenseBase):
    id: UUID
    license_key: str
    order_id: Optional[UUID] = None
    user_id: Optional[UUID] = None
    activations_count: int
    bound_devices_json: List[str]
    valid_from: datetime
    status: str
    created_at: datetime
    
    class Config:
        from_attributes = True

# License activation schemas
class LicenseActivateRequest(BaseModel):
    license_key: str
    fingerprint: str
    metadata: Dict[str, Any] = {}

class LicenseActivateResponse(BaseModel):
    ok: bool
    token: Optional[str] = None
    expires_at: Optional[datetime] = None
    features: Dict[str, Any] = {}
    error: Optional[str] = None

class LicenseValidateRequest(BaseModel):
    license_key: Optional[str] = None
    token: Optional[str] = None

class LicenseValidateResponse(BaseModel):
    valid: bool
    license_key: Optional[str] = None
    expires_at: Optional[datetime] = None
    features: Dict[str, Any] = {}
    error: Optional[str] = None

# Activation log schemas
class ActivationLog(BaseModel):
    id: UUID
    license_id: UUID
    device_fingerprint: str
    ip: Optional[str] = None
    user_agent: Optional[str] = None
    success: bool
    message: Optional[str] = None
    timestamp: datetime
    
    class Config:
        from_attributes = True

# Auth schemas
class Token(BaseModel):
    access_token: str
    token_type: str

class TokenData(BaseModel):
    user_id: Optional[UUID] = None

# Admin schemas
class AdminStats(BaseModel):
    total_users: int
    total_orders: int
    total_licenses: int
    active_licenses: int
    revenue_cents: int
    monthly_revenue_cents: int
