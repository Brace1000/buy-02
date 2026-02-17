#!/bin/bash

echo "Stopping all backend services..."

if [ -f logs/user-service.pid ]; then
    kill $(cat logs/user-service.pid) 2>/dev/null
    rm logs/user-service.pid
    echo "User Service stopped"
fi

if [ -f logs/product-service.pid ]; then
    kill $(cat logs/product-service.pid) 2>/dev/null
    rm logs/product-service.pid
    echo "Product Service stopped"
fi

if [ -f logs/order-service.pid ]; then
    kill $(cat logs/order-service.pid) 2>/dev/null
    rm logs/order-service.pid
    echo "Order Service stopped"
fi

if [ -f logs/cart-service.pid ]; then
    kill $(cat logs/cart-service.pid) 2>/dev/null
    rm logs/cart-service.pid
    echo "Cart Service stopped"
fi

# Kill any remaining Spring Boot processes
pkill -f "spring-boot:run" 2>/dev/null

echo "All services stopped"
