#!/bin/bash

echo "========================================="
echo "Starting E-Commerce Backend Services"
echo "========================================="
echo ""

# Create logs directory
mkdir -p logs

# Function to wait for service to start
wait_for_service() {
    local port=$1
    local service=$2
    local max_attempts=60
    local attempt=0
    
    echo "Waiting for $service on port $port..."
    while [ $attempt -lt $max_attempts ]; do
        if curl -s http://localhost:$port > /dev/null 2>&1; then
            echo "✓ $service is UP on port $port"
            return 0
        fi
        attempt=$((attempt + 1))
        sleep 2
        echo -n "."
    done
    echo ""
    echo "✗ $service failed to start on port $port"
    return 1
}

# Start Product Service (simplest, no dependencies)
echo "Starting Product Service..."
cd backend/product-service
nohup mvn spring-boot:run > ../../logs/product-service.log 2>&1 &
echo $! > ../../logs/product-service.pid
cd ../..
wait_for_service 8082 "Product Service"

# Start User Service
echo ""
echo "Starting User Service..."
cd backend/user-service
nohup mvn spring-boot:run > ../../logs/user-service.log 2>&1 &
echo $! > ../../logs/user-service.pid
cd ../..
wait_for_service 8081 "User Service"

# Start Cart Service
echo ""
echo "Starting Cart Service..."
cd backend/cart-service
nohup mvn spring-boot:run > ../../logs/cart-service.log 2>&1 &
echo $! > ../../logs/cart-service.pid
cd ../..
wait_for_service 8084 "Cart Service"

# Start Order Service
echo ""
echo "Starting Order Service..."
cd backend/order-service
nohup mvn spring-boot:run > ../../logs/order-service.log 2>&1 &
echo $! > ../../logs/order-service.pid
cd ../..
wait_for_service 8083 "Order Service"

echo ""
echo "========================================="
echo "All Services Started Successfully!"
echo "========================================="
echo ""
echo "Service URLs:"
echo "  User Service:    http://localhost:8081"
echo "  Product Service: http://localhost:8082"
echo "  Order Service:   http://localhost:8083"
echo "  Cart Service:    http://localhost:8084"
echo ""
echo "Logs are in ./logs/ directory"
echo "To view logs: tail -f logs/product-service.log"
echo "To stop: ./stop-services.sh"
echo ""
