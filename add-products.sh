#!/bin/bash

echo "Adding test products to database..."
echo ""

# Add products
curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":1,"name":"Gaming Laptop","description":"High-performance gaming laptop with RTX 4060","price":1299.99,"stockQuantity":10,"category":"Electronics","imageUrl":"https://via.placeholder.com/200/0000FF/FFFFFF?text=Laptop"}' \
  2>/dev/null && echo "✓ Added Laptop"

curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":1,"name":"Smartphone","description":"Latest Android smartphone","price":699.99,"stockQuantity":20,"category":"Electronics","imageUrl":"https://via.placeholder.com/200/00FF00/FFFFFF?text=Phone"}' \
  2>/dev/null && echo "✓ Added Phone"

curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":1,"name":"Cotton T-Shirt","description":"Comfortable cotton t-shirt","price":19.99,"stockQuantity":50,"category":"Clothing","imageUrl":"https://via.placeholder.com/200/FF0000/FFFFFF?text=T-Shirt"}' \
  2>/dev/null && echo "✓ Added T-Shirt"

curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":1,"name":"Jeans","description":"Blue denim jeans","price":49.99,"stockQuantity":30,"category":"Clothing","imageUrl":"https://via.placeholder.com/200/0000FF/FFFFFF?text=Jeans"}' \
  2>/dev/null && echo "✓ Added Jeans"

curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":1,"name":"Programming Book","description":"Learn Java programming","price":39.99,"stockQuantity":25,"category":"Books","imageUrl":"https://via.placeholder.com/200/FFFF00/000000?text=Book"}' \
  2>/dev/null && echo "✓ Added Book"

curl -X POST http://localhost:8082/api/products \
  -H "Content-Type: application/json" \
  -d '{"sellerId":1,"name":"Wireless Mouse","description":"Ergonomic wireless mouse","price":29.99,"stockQuantity":40,"category":"Electronics","imageUrl":"https://via.placeholder.com/200/FF00FF/FFFFFF?text=Mouse"}' \
  2>/dev/null && echo "✓ Added Mouse"

echo ""
echo "Done! Products added to database."
echo ""
echo "Now open: http://localhost:4200"
echo "And refresh the page (F5)"
