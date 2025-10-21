import stripe
from fastapi import APIRouter, Request, HTTPException, Depends
from sqlalchemy.orm import Session
from app.database import get_db
from app.models import Order, License
from app.schemas import LicenseCreate
from app.services.license_service import LicenseService
from app.core.config import settings
import json

router = APIRouter()

@router.post("/stripe")
async def stripe_webhook(request: Request, db: Session = Depends(get_db)):
    """Handle Stripe webhook events."""
    payload = await request.body()
    sig_header = request.headers.get('stripe-signature')
    
    try:
        event = stripe.Webhook.construct_event(
            payload, sig_header, settings.STRIPE_WEBHOOK_SECRET
        )
    except ValueError:
        raise HTTPException(status_code=400, detail="Invalid payload")
    except stripe.error.SignatureVerificationError:
        raise HTTPException(status_code=400, detail="Invalid signature")
    
    # Handle the event
    if event['type'] == 'checkout.session.completed':
        await handle_checkout_completed(event['data']['object'], db)
    elif event['type'] == 'payment_intent.payment_failed':
        await handle_payment_failed(event['data']['object'], db)
    elif event['type'] == 'charge.dispute.created':
        await handle_dispute_created(event['data']['object'], db)
    
    return {"status": "success"}

async def handle_checkout_completed(session, db: Session):
    """Handle successful checkout completion."""
    order_id = session['metadata']['order_id']
    user_id = session['metadata']['user_id']
    product_id = session['metadata']['product_id']
    
    # Update order status
    order = db.query(Order).filter(Order.id == order_id).first()
    if not order:
        return
    
    order.status = "paid"
    order.stripe_payment_id = session['payment_intent']
    db.commit()
    
    # Create license
    license_service = LicenseService(db)
    license_data = LicenseCreate(
        product_id=product_id,
        user_id=user_id,
        order_id=order_id,
        type="perpetual",  # or determine based on product
        meta={"features": {"unlimited": True}}  # or get from product
    )
    
    license = license_service.create_license(license_data)
    
    # TODO: Send email to user with license key
    # await send_license_email(user_id, license.license_key)
    
    return license

async def handle_payment_failed(payment_intent, db: Session):
    """Handle failed payment."""
    # Find order by payment intent ID
    order = db.query(Order).filter(Order.stripe_payment_id == payment_intent['id']).first()
    if order:
        order.status = "failed"
        db.commit()

async def handle_dispute_created(dispute, db: Session):
    """Handle chargeback/dispute."""
    # Find order by charge ID
    order = db.query(Order).filter(Order.stripe_payment_id == dispute['charge']).first()
    if order:
        # Revoke associated licenses
        licenses = db.query(License).filter(License.order_id == order.id).all()
        for license in licenses:
            license.status = "revoked"
        db.commit()
