#!/bin/bash

echo "========================================="
echo "E-Commerce Platform - Complete Test"
echo "========================================="
echo ""

# Wait for services
echo "Waiting for services to be ready..."
sleep 60

echo "Testing all functionality..."
echo ""

# Test 1: Products
echo "1. Testing Product Service..."
PRODUCTS=$(curl -s http://localhost:8082/api/products)
if [ -n "$PRODUCTS" ]; then
    echo "   ✅ Products loaded: $(echo $PRODUCTS | grep -o '"id"' | wc -l) products"
else
    echo "   ❌ Products failed"
fi

# Test 2: Search
echo "2. Testing Search..."
SEARCH=$(curl -s "http://localhost:8082/api/products/search?keyword=laptop")
if [ -n "$SEARCH" ]; then
    echo "   ✅ Search working"
else
    echo "   ❌ Search failed"
fi

# Test 3: Filter
echo "3. Testing Filter..."
FILTER=$(curl -s "http://localhost:8082/api/products/filter?category=Electronics")
if [ -n "$FILTER" ]; then
    echo "   ✅ Filter working"
else
    echo "   ❌ Filter failed"
fi

# Test 4: Add to Cart
echo "4. Testing Add to Cart..."
ADD_CART=$(curl -s -X POST http://localhost:8084/api/cart/2/items \
  -H "Content-Type: application/json" \
  -d '{"productId":1,"quantity":2}')
if echo "$ADD_CART" | grep -q '"id"'; then
    echo "   ✅ Add to cart working"
else
    echo "   ❌ Add to cart failed"
    echo "   Response: $ADD_CART"
fi

# Test 5: Get Cart
echo "5. Testing Get Cart..."
GET_CART=$(curl -s http://localhost:8084/api/cart/2)
if echo "$GET_CART" | grep -q '"items"'; then
    echo "   ✅ Get cart working"
    ITEM_COUNT=$(echo $GET_CART | grep -o '"productId"' | wc -l)
    echo "   📦 Cart has $ITEM_COUNT items"
else
    echo "   ❌ Get cart failed"
fi

# Test 6: User Profile
echo "6. Testing User Profile..."
PROFILE=$(curl -s http://localhost:8081/api/users/profile/buyer/2)
if echo "$PROFILE" | grep -q '"userId"'; then
    echo "   ✅ User profile working"
else
    echo "   ❌ User profile failed"
fi

# Test 7: Orders
echo "7. Testing Orders..."
ORDERS=$(curl -s http://localhost:8083/api/orders/user/2)
if [ -n "$ORDERS" ]; then
    echo "   ✅ Orders service working"
else
    echo "   ❌ Orders failed"
fi

echo ""
echo "========================================="
echo "Test Complete!"
echo "========================================="
echo ""
echo "Now open: http://localhost:4200"
echo "And test the full workflow:"
echo "  1. Browse products"
echo "  2. Search and filter"
echo "  3. Add to cart"
echo "  4. Refresh page (cart should persist!)"
echo "  5. Checkout"
echo "  6. View orders"
echo "  7. Check profile"
echo ""
