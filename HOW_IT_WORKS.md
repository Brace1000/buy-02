# How This E-Commerce Project Works

## Simple Explanation

Think of this like a restaurant:

1. **Frontend (Port 4200)** = The Menu & Waiter
   - What you see in your browser
   - Shows products, cart, orders
   - Takes your clicks and sends requests

2. **Backend Services (Ports 8081-8084)** = The Kitchen
   - Product Service: Manages all products
   - Cart Service: Manages shopping carts
   - Order Service: Processes orders
   - User Service: Manages users

3. **Database (PostgreSQL)** = The Storage Room
   - Stores all data (products, orders, users)

## How It Works Step-by-Step

### When You Open http://localhost:4200

```
1. Browser loads Angular app (Frontend)
   ↓
2. Frontend says: "Get me all products!"
   ↓
3. Frontend calls: http://localhost:8082/api/products
   ↓
4. Product Service receives request
   ↓
5. Product Service queries PostgreSQL database
   ↓
6. Database returns products data
   ↓
7. Product Service sends data back to Frontend
   ↓
8. Frontend displays products on the page
```

### When You Add Item to Cart

```
1. You click "Add to Cart" button
   ↓
2. Frontend calls: http://localhost:8084/api/cart/1/items
   ↓
3. Cart Service saves item to database
   ↓
4. Cart Service responds: "Item added!"
   ↓
5. Frontend updates cart display
```

### When You Search for Products

```
1. You type "laptop" and click Search
   ↓
2. Frontend calls: http://localhost:8082/api/products/search?keyword=laptop
   ↓
3. Product Service searches database
   ↓
4. Returns matching products
   ↓
5. Frontend displays search results
```

## Current Status

✅ **Database**: Running (PostgreSQL on port 5432)
✅ **Product Service**: Running (port 8082)
✅ **User Service**: Running (port 8081)
✅ **Cart Service**: Running (port 8084)
✅ **Order Service**: Running (port 8083)
✅ **Frontend**: Running (port 4200)

## The Problem Right Now

The services are running BUT there are NO PRODUCTS in the database!

That's why when you open http://localhost:4200, you see an empty page.

## Solution: Add Test Products

Run this command to add products:

```bash
# Add Laptop
curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":1,"name":"Laptop","description":"Gaming laptop","price":999.99,"stockQuantity":10,"category":"Electronics","imageUrl":"https://via.placeholder.com/200"}'

# Add Phone
curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":1,"name":"Phone","description":"Smartphone","price":599.99,"stockQuantity":20,"category":"Electronics","imageUrl":"https://via.placeholder.com/200"}'

# Add T-Shirt
curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":1,"name":"T-Shirt","description":"Cotton t-shirt","price":19.99,"stockQuantity":50,"category":"Clothing","imageUrl":"https://via.placeholder.com/200"}'

# Add Book
curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":1,"name":"Book","description":"Programming book","price":39.99,"stockQuantity":30,"category":"Books","imageUrl":"https://via.placeholder.com/200"}'
```

## After Adding Products

1. Go to http://localhost:4200
2. Refresh the page (F5)
3. You should now see 4 products!
4. Try:
   - Click on products
   - Search for "laptop"
   - Filter by category
   - Add items to cart
   - Go to checkout

## What Each Page Does

### Products Page (http://localhost:4200/products)
- Shows all products
- Search by keyword
- Filter by category and price
- Add to cart button

### Cart Page (http://localhost:4200/cart)
- Shows items in your cart
- Update quantities
- Remove items
- Proceed to checkout

### Checkout Page (http://localhost:4200/checkout)
- Enter shipping address
- Select payment method
- Place order

### Orders Page (http://localhost:4200/orders)
- View all your orders
- See order status
- Cancel orders
- Search orders by status

### Profile Page (http://localhost:4200/profile)
- See how much money you spent
- See your most purchased products
- View statistics

## Architecture Diagram

```
┌─────────────────────────────────────────┐
│  Browser (http://localhost:4200)       │
│  ┌───────────────────────────────────┐ │
│  │  Angular Frontend                 │ │
│  │  - Product List                   │ │
│  │  - Shopping Cart                  │ │
│  │  - Checkout                       │ │
│  │  - Orders                         │ │
│  └───────────────────────────────────┘ │
└─────────────────────────────────────────┘
              ↓ HTTP Requests
┌─────────────────────────────────────────┐
│  Backend Services (Spring Boot)         │
│  ┌─────────────┐  ┌─────────────┐      │
│  │ User (8081) │  │Product(8082)│      │
│  └─────────────┘  └─────────────┘      │
│  ┌─────────────┐  ┌─────────────┐      │
│  │Order (8083) │  │ Cart (8084) │      │
│  └─────────────┘  └─────────────┘      │
└─────────────────────────────────────────┘
              ↓ SQL Queries
┌─────────────────────────────────────────┐
│  PostgreSQL Database (port 5432)        │
│  - users table                          │
│  - products table                       │
│  - carts table                          │
│  - orders table                         │
└─────────────────────────────────────────┘
```

## Summary

1. **Frontend** = What you see and click
2. **Backend** = Processes your requests
3. **Database** = Stores all data

All three must be running for the app to work!

Right now they ARE running, but the database is empty.
Add products using the curl commands above, then refresh your browser!
