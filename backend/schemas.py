from pydantic import BaseModel, EmailStr
from typing import Optional, List
from datetime import datetime
from models import UserRole, OrderStatus

class UserBase(BaseModel):
    full_name: str
    phone_number: str
    role: UserRole = UserRole.CUSTOMER

class UserCreate(UserBase):
    password: str

class UserResponse(UserBase):
    id: int
    created_at: datetime
    is_active: bool

    class Config:
        from_attributes = True

class Token(BaseModel):
    access_token: str
    token_type: str
    user: UserResponse

class LoginRequest(BaseModel):
    phone_number: str
    password: str

# Order Schemas
class OrderCreate(BaseModel):
    neighborhood: str
    delivery_lat: float
    delivery_lng: float
    total_price: float
    payment_method: str = "Cash"

class OrderResponse(BaseModel):
    id: int
    status: OrderStatus
    neighborhood: str
    total_price: float
    created_at: datetime
    
    class Config:
        from_attributes = True
