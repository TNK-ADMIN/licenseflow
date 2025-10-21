from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session
from typing import List, Optional
from app.database import get_db
from app.models import User, License, Order, Product, ActivationLog
from app.schemas import (
    License as LicenseSchema, LicenseCreate, LicenseUpdate,
    User as UserSchema, Order as OrderSchema, Product as ProductSchema,
    AdminStats, ActivationLog as ActivationLogSchema
)
from app.services.license_service import LicenseService
from app.routers.auth import get_current_admin_user
from sqlalchemy import func, and_
from datetime import datetime, timedelta

router = APIRouter()

@router.get("/stats", response_model=AdminStats)
async def get_admin_stats(
    current_user: User = Depends(get_current_admin_user),
    db: Session = Depends(get_db)
):
    """Get admin dashboard statistics."""
    # Total counts
    total_users = db.query(User).count()
    total_orders = db.query(Order).count()
    total_licenses = db.query(License).count()
    active_licenses = db.query(License).filter(License.status == "active").count()
    
    # Revenue calculations
    total_revenue = db.query(func.sum(Order.amount_cents)).filter(Order.status == "paid").scalar() or 0
    
    # Monthly revenue (last 30 days)
    thirty_days_ago = datetime.utcnow() - timedelta(days=30)
    monthly_revenue = db.query(func.sum(Order.amount_cents)).filter(
        and_(Order.status == "paid", Order.created_at >= thirty_days_ago)
    ).scalar() or 0
    
    return AdminStats(
        total_users=total_users,
        total_orders=total_orders,
        total_licenses=total_licenses,
        active_licenses=active_licenses,
        revenue_cents=total_revenue,
        monthly_revenue_cents=monthly_revenue
    )

@router.get("/users", response_model=List[UserSchema])
async def get_users(
    skip: int = Query(0, ge=0),
    limit: int = Query(100, ge=1, le=1000),
    current_user: User = Depends(get_current_admin_user),
    db: Session = Depends(get_db)
):
    """Get all users with pagination."""
    users = db.query(User).offset(skip).limit(limit).all()
    return users

@router.get("/orders", response_model=List[OrderSchema])
async def get_orders(
    skip: int = Query(0, ge=0),
    limit: int = Query(100, ge=1, le=1000),
    status: Optional[str] = Query(None),
    current_user: User = Depends(get_current_admin_user),
    db: Session = Depends(get_db)
):
    """Get all orders with pagination and filtering."""
    query = db.query(Order)
    
    if status:
        query = query.filter(Order.status == status)
    
    orders = query.offset(skip).limit(limit).all()
    return orders

@router.get("/licenses", response_model=List[LicenseSchema])
async def get_licenses(
    skip: int = Query(0, ge=0),
    limit: int = Query(100, ge=1, le=1000),
    status: Optional[str] = Query(None),
    product_id: Optional[str] = Query(None),
    current_user: User = Depends(get_current_admin_user),
    db: Session = Depends(get_db)
):
    """Get all licenses with pagination and filtering."""
    query = db.query(License)
    
    if status:
        query = query.filter(License.status == status)
    if product_id:
        query = query.filter(License.product_id == product_id)
    
    licenses = query.offset(skip).limit(limit).all()
    return licenses

@router.post("/licenses", response_model=LicenseSchema)
async def create_license(
    license_data: LicenseCreate,
    current_user: User = Depends(get_current_admin_user),
    db: Session = Depends(get_db)
):
    """Create a new license manually."""
    license_service = LicenseService(db)
    license = license_service.create_license(license_data)
    return license

@router.patch("/licenses/{license_id}", response_model=LicenseSchema)
async def update_license(
    license_id: str,
    license_update: LicenseUpdate,
    current_user: User = Depends(get_current_admin_user),
    db: Session = Depends(get_db)
):
    """Update a license."""
    license = db.query(License).filter(License.id == license_id).first()
    if not license:
        raise HTTPException(status_code=404, detail="License not found")
    
    # Update fields
    for field, value in license_update.dict(exclude_unset=True).items():
        setattr(license, field, value)
    
    db.commit()
    db.refresh(license)
    return license

@router.post("/licenses/{license_id}/revoke")
async def revoke_license(
    license_id: str,
    current_user: User = Depends(get_current_admin_user),
    db: Session = Depends(get_db)
):
    """Revoke a license."""
    license_service = LicenseService(db)
    success = license_service.revoke_license(license_id)
    
    if not success:
        raise HTTPException(status_code=404, detail="License not found")
    
    return {"message": "License revoked successfully"}

@router.get("/activations", response_model=List[ActivationLogSchema])
async def get_activation_logs(
    skip: int = Query(0, ge=0),
    limit: int = Query(100, ge=1, le=1000),
    license_id: Optional[str] = Query(None),
    success: Optional[bool] = Query(None),
    current_user: User = Depends(get_current_admin_user),
    db: Session = Depends(get_db)
):
    """Get activation logs with filtering."""
    query = db.query(ActivationLog)
    
    if license_id:
        query = query.filter(ActivationLog.license_id == license_id)
    if success is not None:
        query = query.filter(ActivationLog.success == success)
    
    logs = query.order_by(ActivationLog.timestamp.desc()).offset(skip).limit(limit).all()
    return logs

@router.get("/products", response_model=List[ProductSchema])
async def get_products(
    current_user: User = Depends(get_current_admin_user),
    db: Session = Depends(get_db)
):
    """Get all products."""
    products = db.query(Product).all()
    return products
