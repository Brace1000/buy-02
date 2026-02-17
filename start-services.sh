#!/bin/bash

echo "Starting all backend services..."

# Start User Service
echo "Starting User Service on port 8081..."
cd backend/user-service
mvn spring-boot:run > ../../logs/user-service.log 2>&1 &
echo $! > ../../logs/user-service.pid
cd ../..

sleep 5

# Start Product Service
echo "Starting Product Service on port 8082..."
cd backend/product-service
mvn spring-boot:run > ../../logs/product-service.log 2>&1 &
echo $! > ../../logs/product-service.pid
cd ../..

sleep 5

# Start Order Service
echo "Starting Order Service on port 8083..."
cd backend/order-service
mvn spring-boot:run > ../../logs/order-service.log 2>&1 &
echo $! > ../../logs/order-service.pid
cd ../..

sleep 5

# Start Cart Service
echo "Starting Cart Service on port 8084..."
cd backend/cart-service
mvn spring-boot:run > ../../logs/cart-service.log 2>&1 &
echo $! > ../../logs/cart-service.pid
cd ../..

echo ""
echo "All services started!"
echo "Logs are in ./logs/ directory"
echo ""
echo "Services:"
echo "  User Service:    http://localhost:8081"
echo "  Product Service: http://localhost:8082"
echo "  Order Service:   http://localhost:8083"
echo "  Cart Service:    http://localhost:8084"
echo ""
echo "To stop services, run: ./stop-services.sh"
