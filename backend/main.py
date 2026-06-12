from fastapi import FastAPI, Depends, HTTPException, status
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy.orm import Session
import models
import schemas
import auth
from database import engine, get_db

# Create database tables
models.Base.metadata.create_all(bind=engine)

app = FastAPI(
    title="Waitek API",
    description="Backend API for Waitek Water Delivery Platform (Yemen Version)",
    version="1.0.0"
)

# Enable CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.post("/register", response_model=schemas.Token)
def register(user_data: schemas.UserCreate, db: Session = Depends(get_db)):
    # Check if user exists
    db_user = db.query(models.User).filter(models.User.phone_number == user_data.phone_number).first()
    if db_user:
        raise HTTPException(status_code=400, detail="Phone number already registered")
    
    # Create user
    hashed_password = auth.get_password_hash(user_data.password)
    new_user = models.User(
        full_name=user_data.full_name,
        phone_number=user_data.phone_number,
        password_hash=hashed_password,
        role=user_data.role
    )
    db.add(new_user)
    db.commit()
    db.refresh(new_user)
    
    # Generate token
    access_token = auth.create_access_token(data={"sub": new_user.phone_number})
    return {"access_token": access_token, "token_type": "bearer", "user": new_user}

@app.post("/login", response_model=schemas.Token)
def login(login_data: schemas.LoginRequest, db: Session = Depends(get_db)):
    user = db.query(models.User).filter(models.User.phone_number == login_data.phone_number).first()
    if not user or not auth.verify_password(login_data.password, user.password_hash):
        raise HTTPException(status_code=status.HTTP_401_UNAUTHORIZED, detail="Invalid phone number or password")
    
    access_token = auth.create_access_token(data={"sub": user.phone_number})
    return {"access_token": access_token, "token_type": "bearer", "user": user}

# Order Endpoints
@app.post("/orders", response_model=schemas.OrderResponse)
def create_order(order_data: schemas.OrderCreate, db: Session = Depends(get_db)):
    # In a real app, we'd get the user from the token
    # For now, let's assume a demo user ID 1
    new_order = models.Order(
        customer_id=1, 
        status=models.OrderStatus.PENDING,
        neighborhood=order_data.neighborhood,
        delivery_lat=order_data.delivery_lat,
        delivery_lng=order_data.delivery_lng,
        total_price=order_data.total_price,
        payment_method=order_data.payment_method
    )
    db.add(new_order)
    db.commit()
    db.refresh(new_order)
    return new_order

@app.get("/orders", response_model=List[schemas.OrderResponse])
def get_user_orders(db: Session = Depends(get_db)):
    return db.query(models.Order).all()

@app.get("/truck-types")
def get_truck_types():
    return [
        {"id": 1, "name": "وايت صغير", "capacity": "3000 لتر", "price": 5000},
        {"id": 2, "name": "وايت متوسط", "capacity": "6000 لتر", "price": 9000},
        {"id": 3, "name": "وايت كبير (عايدي)", "capacity": "12000 لتر", "price": 16000},
    ]

# Wallet & Payments
@app.post("/wallet/pay")
def pay_from_wallet(amount: float, method: str = "General", db: Session = Depends(get_db)):
    if method == "Karimi":
        # Specific simulation for Karimi Jawwal
        return {"status": "success", "provider": "Karimi", "transaction_id": "KJ-123456"}
    return {"status": "success", "remaining_balance": 15000 - amount}

# Subscriptions
@app.post("/subscriptions")
def create_subscription(sub_data: dict, db: Session = Depends(get_db)):
    new_sub = models.Subscription(
        user_id=1, # Demo
        plan_name=sub_data["plan_name"],
        truck_size_id=sub_data["truck_size_id"],
        frequency_days=sub_data["frequency_days"]
    )
    db.add(new_sub)
    db.commit()
    return {"status": "subscription_active", "id": new_sub.id}

# Ratings
@app.post("/ratings")
def post_rating(rating_data: dict, db: Session = Depends(get_db)):
    new_rating = models.Rating(
        order_id=rating_data["order_id"],
        stars=rating_data["stars"],
        water_quality_score=rating_data["water_quality_score"],
        comment=rating_data.get("comment")
    )
    db.add(new_rating)
    db.commit()
    return {"status": "rating_saved"}

# Route Optimization (Skeleton)
@app.get("/driver/optimized-route")
def get_optimized_route(driver_id: int):
    # This would call an AI/TSP algorithm in production
    return {
        "orders_sequence": [101, 105, 102],
        "estimated_fuel_saved_liters": 2.5
    }

@app.get("/")
async def root():
    return {
        "message": "Welcome to Waitek API (Yemen)",
        "status": "Running",
        "docs": "/docs"
    }

@app.get("/health")
async def health_check():
    return {"status": "healthy"}

if __name__ == "__main__":
    import uvicorn
    uvicorn.run("main:app", host="0.0.0.0", port=8000, reload=True)
