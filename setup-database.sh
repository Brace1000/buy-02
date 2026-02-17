#!/bin/bash

echo "=== E-Commerce Platform Setup ==="

# Install PostgreSQL
echo "Installing PostgreSQL..."
sudo apt update
sudo apt install -y postgresql postgresql-contrib

# Start PostgreSQL service
echo "Starting PostgreSQL service..."
sudo service postgresql start

# Create database and user
echo "Setting up database..."
sudo -u postgres psql -c "CREATE DATABASE ecommerce;"
sudo -u postgres psql -c "CREATE USER ecommerce_user WITH PASSWORD 'ecommerce123';"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE ecommerce TO ecommerce_user;"

# Run schema
echo "Creating database schema..."
sudo -u postgres psql -d ecommerce -f database/schema.sql

echo "Database setup complete!"
echo ""
echo "Database credentials:"
echo "  Database: ecommerce"
echo "  Username: ecommerce_user"
echo "  Password: ecommerce123"
echo "  Host: localhost"
echo "  Port: 5432"
