import stripe
from fastapi import APIRouter, Depends, HTTPException, Request
from sqlalchemy.orm import Session
from app.database import get_db
from app.models import User, Product, Order
from app.schemas import OrderCreate, Order as OrderSchema
from app.routers.auth import get_current_user
from app.core.config import settings
from typing import List

router = APIRouter()

# Configure Stripe
stripe.api_key = settings.STRIPE_SECRET_KEY

@router.get("/products", response_model=List[dict])
async def get_products_for_sale(db: Session = Depends(get_db)):
    """Get all active products for sale."""
    products = db.query(Product).filter(Product.is_active == True).all()
    return [
        {
            "id": str(product.id),
            "name": product.name,
            "description": product.description,
            "price_cents": product.price_cents,
            "currency": product.currency,
            "features": product.features_json
        }
        for product in products
    ]

@router.post("/create-checkout-session")
async def create_checkout_session(
    product_id: str,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Create a Stripe checkout session."""
    # Get product
    product = db.query(Product).filter(Product.id == product_id).first()
    if not product:
        raise HTTPException(status_code=404, detail="Product not found")
    
    # Create order record
    order = Order(
        user_id=current_user.id,
        product_id=product.id,
        amount_cents=product.price_cents,
        currency=product.currency,
        status="pending"
    )
    db.add(order)
    db.commit()
    db.refresh(order)
    
    try:
        # Create Stripe checkout session
        checkout_session = stripe.checkout.Session.create(
            payment_method_types=['card'],
            line_items=[
                {
                    'price_data': {
                        'currency': product.currency.lower(),
                        'product_data': {
                            'name': product.name,
                            'description': product.description,
                        },
                        'unit_amount': product.price_cents,
                    },
                    'quantity': 1,
                }
            ],
            mode='payment',
            success_url=f"{settings.FRONTEND_URL}/payment/success?session_id={{CHECKOUT_SESSION_ID}}",
            cancel_url=f"{settings.FRONTEND_URL}/payment/cancel",
            metadata={
                'order_id': str(order.id),
                'user_id': str(current_user.id),
                'product_id': str(product.id)
            }
        )
        
        # Update order with session ID
        order.stripe_session_id = checkout_session.id
        db.commit()
        
        return {"checkout_url": checkout_session.url}
        
    except stripe.error.StripeError as e:
        # Update order status to failed
        order.status = "failed"
        db.commit()
        raise HTTPException(status_code=400, detail=str(e))

@router.get("/orders", response_model=List[OrderSchema])
async def get_user_orders(
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get current user's orders."""
    orders = db.query(Order).filter(Order.user_id == current_user.id).all()
    return orders

@router.get("/orders/{order_id}", response_model=OrderSchema)
async def get_order(
    order_id: str,
    current_user: User = Depends(get_current_user),
    db: Session = Depends(get_db)
):
    """Get a specific order."""
    order = db.query(Order).filter(
        Order.id == order_id,
        Order.user_id == current_user.id
    ).first()
    
    if not order:
        raise HTTPException(status_code=404, detail="Order not found")
    
    return order
