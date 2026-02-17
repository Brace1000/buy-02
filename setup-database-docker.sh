#!/bin/bash

echo "=== E-Commerce Platform Setup (Docker) ==="

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "Docker not found. Installing Docker..."
    curl -fsSL https://get.docker.com -o get-docker.sh
    sudo sh get-docker.sh
    sudo usermod -aG docker $USER
    rm get-docker.sh
fi

# Start PostgreSQL container
echo "Starting PostgreSQL container..."
docker run -d \
  --name ecommerce-postgres \
  -e POSTGRES_DB=ecommerce \
  -e POSTGRES_USER=ecommerce_user \
  -e POSTGRES_PASSWORD=ecommerce123 \
  -p 5432:5432 \
  postgres:14

# Wait for PostgreSQL to start
echo "Waiting for PostgreSQL to start..."
sleep 5

# Create schema
echo "Creating database schema..."
docker exec -i ecommerce-postgres psql -U ecommerce_user -d ecommerce < database/schema.sql

echo "Database setup complete!"
echo ""
echo "Database credentials:"
echo "  Database: ecommerce"
echo "  Username: ecommerce_user"
echo "  Password: ecommerce123"
echo "  Host: localhost"
echo "  Port: 5432"
echo ""
echo "To stop: docker stop ecommerce-postgres"
echo "To start: docker start ecommerce-postgres"
echo "To remove: docker rm -f ecommerce-postgres"
