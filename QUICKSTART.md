# Quick Start Guide

## Database Setup

You have two options to set up PostgreSQL:

### Option 1: Install PostgreSQL Directly (Recommended for Production)

```bash
./setup-database.sh
```

This will:
- Install PostgreSQL on your system
- Create the `ecommerce` database
- Create user `ecommerce_user` with password `ecommerce123`
- Run the database schema

### Option 2: Use Docker (Easiest for Development)

```bash
./setup-database-docker.sh
```

This will:
- Install Docker (if not present)
- Run PostgreSQL in a container
- Create and initialize the database

**Docker Commands:**
```bash
# Stop database
docker stop ecommerce-postgres

# Start database
docker start ecommerce-postgres

# Remove database
docker rm -f ecommerce-postgres
```

### Option 3: Manual Installation

```bash
# Install PostgreSQL
sudo apt update
sudo apt install postgresql postgresql-contrib

# Start service
sudo service postgresql start

# Create database
sudo -u postgres createdb ecommerce

# Run schema
sudo -u postgres psql -d ecommerce -f database/schema.sql
```

## Update Database Credentials

After setting up the database, update the credentials in all service configuration files:

**Files to update:**
- `backend/user-service/src/main/resources/application.properties`
- `backend/product-service/src/main/resources/application.properties`
- `backend/order-service/src/main/resources/application.properties`
- `backend/cart-service/src/main/resources/application.properties`

**Default credentials:**
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/ecommerce
spring.datasource.username=ecommerce_user
spring.datasource.password=ecommerce123
```

## Start Backend Services

```bash
# Build all services
cd backend
mvn clean install

# Start each service in separate terminals
cd user-service && mvn spring-boot:run     # Port 8081
cd product-service && mvn spring-boot:run  # Port 8082
cd order-service && mvn spring-boot:run    # Port 8083
cd cart-service && mvn spring-boot:run     # Port 8084
```

## Start Frontend

```bash
cd frontend
npm install
npm start
```

Access the application at: http://localhost:4200

## Verify Setup

1. **Check PostgreSQL:**
```bash
psql -U ecommerce_user -d ecommerce -h localhost
# Password: ecommerce123
```

2. **Check Backend Services:**
- User Service: http://localhost:8081/api/users/register
- Product Service: http://localhost:8082/api/products
- Order Service: http://localhost:8083/api/orders
- Cart Service: http://localhost:8084/api/cart/1

3. **Check Frontend:**
- Open browser: http://localhost:4200

## Troubleshooting

### PostgreSQL Connection Error
```bash
# Check if PostgreSQL is running
sudo service postgresql status

# Or for Docker
docker ps | grep postgres
```

### Port Already in Use
```bash
# Find and kill process
lsof -ti:8081 | xargs kill -9
```

### Maven Build Error
```bash
# Clean and rebuild
mvn clean install -U
```

### Frontend Build Error
```bash
# Clear cache
rm -rf node_modules package-lock.json
npm install
```
