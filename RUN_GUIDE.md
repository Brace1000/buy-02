# Complete Setup and Run Guide

## Step 1: Setup Database

### Option A: Using Docker (Recommended)
```bash
# Add your user to docker group (one-time setup)
sudo usermod -aG docker $USER
newgrp docker

# Run the setup script
./setup-database-docker.sh
```

### Option B: Using System PostgreSQL
```bash
# Install PostgreSQL
sudo apt update
sudo apt install postgresql postgresql-contrib

# Start PostgreSQL
sudo service postgresql start

# Create database
sudo -u postgres psql -c "CREATE DATABASE ecommerce;"
sudo -u postgres psql -c "CREATE USER ecommerce_user WITH PASSWORD 'ecommerce123';"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE ecommerce TO ecommerce_user;"
sudo -u postgres psql -c "ALTER DATABASE ecommerce OWNER TO ecommerce_user;"

# Run schema
sudo -u postgres psql -d ecommerce -f database/schema.sql
```

## Step 2: Verify Database Connection

```bash
# Test connection
psql -U ecommerce_user -d ecommerce -h localhost -c "SELECT version();"
# Password: ecommerce123
```

## Step 3: Start Backend Services

### Option A: Using the startup script
```bash
./start-services.sh
```

### Option B: Manual start (in separate terminals)
```bash
# Terminal 1 - User Service
cd backend/user-service
mvn spring-boot:run

# Terminal 2 - Product Service
cd backend/product-service
mvn spring-boot:run

# Terminal 3 - Order Service
cd backend/order-service
mvn spring-boot:run

# Terminal 4 - Cart Service
cd backend/cart-service
mvn spring-boot:run
```

## Step 4: Verify Backend Services

Wait 30-60 seconds for services to start, then test:

```bash
# Test User Service (8081)
curl http://localhost:8081/api/users/register \
  -X POST \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"pass123","firstName":"John","lastName":"Doe","role":"BUYER"}'

# Test Product Service (8082)
curl http://localhost:8082/api/products

# Test Order Service (8083)
curl http://localhost:8083/api/orders/user/1

# Test Cart Service (8084)
curl http://localhost:8084/api/cart/1
```

## Step 5: Start Frontend

```bash
cd frontend
npm start
```

Access at: http://localhost:4200

## Troubleshooting

### Issue: CORS errors in browser
**Cause**: Backend services not running
**Solution**: 
```bash
# Check if services are running
ps aux | grep spring-boot

# Check logs
tail -f logs/*.log

# Restart services
./stop-services.sh
./start-services.sh
```

### Issue: Database connection error
**Cause**: PostgreSQL not running or wrong credentials
**Solution**:
```bash
# Check PostgreSQL status
sudo service postgresql status
# OR for Docker
docker ps | grep postgres

# Restart PostgreSQL
sudo service postgresql restart
# OR for Docker
docker restart ecommerce-postgres
```

### Issue: Port already in use
**Solution**:
```bash
# Find and kill process on port 8081
lsof -ti:8081 | xargs kill -9

# Or kill all Spring Boot processes
pkill -f spring-boot:run
```

### Issue: Maven build fails
**Solution**:
```bash
cd backend
mvn clean install -U
```

## Quick Test Data

Once services are running, add test data:

```bash
# Create a seller
curl -X POST http://localhost:8081/api/users/register \
  -H "Content-Type: application/json" \
  -d '{"email":"seller@test.com","password":"pass","firstName":"Jane","lastName":"Seller","role":"SELLER"}'

# Create products
curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":2,"name":"Laptop","description":"High-performance laptop","price":999.99,"stockQuantity":10,"category":"Electronics","imageUrl":"https://via.placeholder.com/200"}'

curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":2,"name":"T-Shirt","description":"Cotton t-shirt","price":19.99,"stockQuantity":50,"category":"Clothing","imageUrl":"https://via.placeholder.com/200"}'

curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":2,"name":"Book","description":"Programming book","price":39.99,"stockQuantity":20,"category":"Books","imageUrl":"https://via.placeholder.com/200"}'
```

## Service URLs

- **Frontend**: http://localhost:4200
- **User Service**: http://localhost:8081
- **Product Service**: http://localhost:8082
- **Order Service**: http://localhost:8083
- **Cart Service**: http://localhost:8084

## Stop Services

```bash
./stop-services.sh
```
