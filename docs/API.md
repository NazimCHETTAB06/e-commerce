# 📚 API Documentation

Complete REST API documentation for the E-Commerce Platform backend.

## Base URL

**Development**: `http://localhost:5000/api`  
**Production**: `https://your-api.com/api`

## Authentication

All authenticated endpoints require a Bearer token in the Authorization header:

```http
Authorization: Bearer <your_jwt_token>
```

## Response Format

All endpoints return JSON responses with the following format:

### Success Response

```json
{
  "success": true,
  "data": { /* response data */ },
  "message": "Success message"
}
```

### Error Response

```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "Error description",
    "details": { /* additional details */ }
  }
}
```

---

## Authentication Endpoints

### POST /auth/register

Register a new user account.

**Request**

```json
{
  "email": "user@example.com",
  "password": "SecurePass123!",
  "firstName": "John",
  "lastName": "Doe"
}
```

**Response (201)**

```json
{
  "success": true,
  "data": {
    "user": {
      "id": "user_123",
      "email": "user@example.com",
      "firstName": "John",
      "lastName": "Doe",
      "role": "CLIENT",
      "createdAt": "2024-01-01T00:00:00Z"
    },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

**Validation Rules**

- `email`: Valid email format, must be unique
- `password`: Minimum 8 characters, must contain uppercase, lowercase, number, and special character
- `firstName`: 1-50 characters
- `lastName`: 1-50 characters

**Error Codes**

- `INVALID_EMAIL` - Email format invalid
- `EMAIL_EXISTS` - Email already registered
- `WEAK_PASSWORD` - Password doesn't meet requirements
- `VALIDATION_ERROR` - Request validation failed

---

### POST /auth/login

Authenticate user and receive JWT token.

**Request**

```json
{
  "email": "user@example.com",
  "password": "SecurePass123!"
}
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "user": {
      "id": "user_123",
      "email": "user@example.com",
      "firstName": "John",
      "lastName": "Doe",
      "role": "CLIENT"
    },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

**Error Codes**

- `INVALID_CREDENTIALS` - Email or password incorrect
- `USER_NOT_FOUND` - User doesn't exist
- `ACCOUNT_DISABLED` - User account is disabled

---

### GET /auth/profile

Get authenticated user's profile.

**Headers**

```http
Authorization: Bearer <token>
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "id": "user_123",
    "email": "user@example.com",
    "firstName": "John",
    "lastName": "Doe",
    "role": "CLIENT",
    "createdAt": "2024-01-01T00:00:00Z",
    "updatedAt": "2024-01-01T00:00:00Z"
  }
}
```

**Error Codes**

- `UNAUTHORIZED` - Missing or invalid token
- `USER_NOT_FOUND` - User no longer exists

---

### POST /auth/logout

Logout user (optional - invalidates token on client).

**Headers**

```http
Authorization: Bearer <token>
```

**Response (200)**

```json
{
  "success": true,
  "message": "Logged out successfully"
}
```

---

## Product Endpoints

### GET /products

List all products with pagination and filtering.

**Query Parameters**

```
page=1                 # Page number (default: 1)
limit=10               # Items per page (default: 10)
search=laptop          # Search in name and description
category=electronics   # Filter by category
minPrice=100           # Minimum price filter
maxPrice=5000          # Maximum price filter
sortBy=name            # Sort field: name, price, createdAt (default: createdAt)
sortOrder=asc          # Sort order: asc, desc (default: desc)
```

**Request Example**

```http
GET /products?page=1&limit=10&category=electronics&sortBy=price&sortOrder=asc
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "items": [
      {
        "id": "prod_123",
        "name": "Gaming Laptop",
        "description": "High-performance laptop for gaming",
        "price": 1299.99,
        "image": "https://cdn.example.com/laptop.jpg",
        "images": ["url1", "url2"],
        "sku": "LAPTOP-001",
        "categoryId": "cat_123",
        "stock": 50,
        "createdAt": "2024-01-01T00:00:00Z"
      }
    ],
    "pagination": {
      "page": 1,
      "limit": 10,
      "total": 25,
      "pages": 3
    }
  }
}
```

---

### GET /products/:id

Get single product details.

**Request**

```http
GET /products/prod_123
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "id": "prod_123",
    "name": "Gaming Laptop",
    "description": "High-performance laptop for gaming",
    "price": 1299.99,
    "image": "https://cdn.example.com/laptop.jpg",
    "images": ["url1", "url2"],
    "sku": "LAPTOP-001",
    "categoryId": "cat_123",
    "stock": 50,
    "inventory": {
      "id": "inv_123",
      "quantity": 50,
      "location": "Warehouse A"
    },
    "reviews": [
      {
        "id": "rev_123",
        "rating": 5,
        "comment": "Excellent product!",
        "userId": "user_456",
        "createdAt": "2024-01-01T00:00:00Z"
      }
    ],
    "createdAt": "2024-01-01T00:00:00Z"
  }
}
```

**Error Codes**

- `PRODUCT_NOT_FOUND` - Product doesn't exist

---

### POST /products

Create new product (Admin only).

**Headers**

```http
Authorization: Bearer <admin_token>
```

**Request**

```json
{
  "name": "Gaming Laptop",
  "description": "High-performance laptop for gaming",
  "price": 1299.99,
  "sku": "LAPTOP-001",
  "image": "https://cdn.example.com/laptop.jpg",
  "images": ["url1", "url2"],
  "categoryId": "cat_123",
  "stock": 50
}
```

**Response (201)**

```json
{
  "success": true,
  "data": {
    "id": "prod_123",
    "name": "Gaming Laptop",
    "price": 1299.99,
    "sku": "LAPTOP-001",
    "stock": 50,
    "createdAt": "2024-01-01T00:00:00Z"
  }
}
```

**Validation**

- `name`: 1-255 characters, required
- `description`: 0-2000 characters
- `price`: Positive number, required
- `sku`: Unique identifier, required
- `categoryId`: Valid category ID
- `stock`: Non-negative integer

**Error Codes**

- `UNAUTHORIZED` - Not authenticated
- `FORBIDDEN` - User is not admin
- `SKU_EXISTS` - SKU already in use
- `VALIDATION_ERROR` - Request validation failed

---

### PUT /products/:id

Update product (Admin only).

**Headers**

```http
Authorization: Bearer <admin_token>
```

**Request**

```json
{
  "name": "Gaming Laptop Pro",
  "price": 1399.99,
  "stock": 45
}
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "id": "prod_123",
    "name": "Gaming Laptop Pro",
    "price": 1399.99,
    "stock": 45,
    "updatedAt": "2024-01-02T00:00:00Z"
  }
}
```

---

### DELETE /products/:id

Delete product (Admin only).

**Headers**

```http
Authorization: Bearer <admin_token>
```

**Response (200)**

```json
{
  "success": true,
  "message": "Product deleted successfully"
}
```

**Error Codes**

- `PRODUCT_NOT_FOUND` - Product doesn't exist
- `PRODUCT_HAS_ORDERS` - Cannot delete product with orders

---

## Cart Endpoints

### GET /cart

Get current user's cart.

**Headers**

```http
Authorization: Bearer <token>
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "items": [
      {
        "productId": "prod_123",
        "quantity": 2,
        "price": 1299.99,
        "subtotal": 2599.98
      }
    ],
    "total": 2599.98,
    "itemCount": 2
  }
}
```

---

### POST /cart/add

Add item to cart.

**Headers**

```http
Authorization: Bearer <token>
```

**Request**

```json
{
  "productId": "prod_123",
  "quantity": 2
}
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "items": [
      {
        "productId": "prod_123",
        "quantity": 2,
        "price": 1299.99,
        "subtotal": 2599.98
      }
    ],
    "total": 2599.98
  }
}
```

---

### POST /cart/remove

Remove item from cart.

**Headers**

```http
Authorization: Bearer <token>
```

**Request**

```json
{
  "productId": "prod_123"
}
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "items": [],
    "total": 0
  }
}
```

---

## Order Endpoints

### POST /orders

Create new order.

**Headers**

```http
Authorization: Bearer <token>
```

**Request**

```json
{
  "items": [
    {
      "productId": "prod_123",
      "quantity": 2
    }
  ],
  "shippingAddress": {
    "street": "123 Main St",
    "city": "New York",
    "state": "NY",
    "zip": "10001",
    "country": "US"
  }
}
```

**Response (201)**

```json
{
  "success": true,
  "data": {
    "id": "order_123",
    "userId": "user_123",
    "items": [
      {
        "productId": "prod_123",
        "quantity": 2,
        "price": 1299.99,
        "subtotal": 2599.98
      }
    ],
    "subtotal": 2599.98,
    "tax": 207.99,
    "shipping": 15.00,
    "total": 2822.97,
    "status": "PENDING",
    "createdAt": "2024-01-01T00:00:00Z"
  }
}
```

---

### GET /orders

List user's orders.

**Headers**

```http
Authorization: Bearer <token>
```

**Query Parameters**

```
page=1
limit=10
status=PENDING    # Filter by status: PENDING, PAID, SHIPPED, DELIVERED, CANCELLED
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "items": [
      {
        "id": "order_123",
        "total": 2822.97,
        "status": "PENDING",
        "createdAt": "2024-01-01T00:00:00Z"
      }
    ],
    "pagination": {
      "page": 1,
      "limit": 10,
      "total": 5,
      "pages": 1
    }
  }
}
```

---

### GET /orders/:id

Get order details.

**Headers**

```http
Authorization: Bearer <token>
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "id": "order_123",
    "userId": "user_123",
    "items": [
      {
        "id": "item_123",
        "productId": "prod_123",
        "quantity": 2,
        "price": 1299.99,
        "subtotal": 2599.98
      }
    ],
    "subtotal": 2599.98,
    "tax": 207.99,
    "shipping": 15.00,
    "total": 2822.97,
    "status": "PENDING",
    "paymentStatus": "UNPAID",
    "shippingAddress": {
      "street": "123 Main St",
      "city": "New York",
      "state": "NY",
      "zip": "10001"
    },
    "createdAt": "2024-01-01T00:00:00Z",
    "updatedAt": "2024-01-01T00:00:00Z"
  }
}
```

---

## Payment Endpoints

### POST /payments/intent

Create Stripe payment intent.

**Headers**

```http
Authorization: Bearer <token>
```

**Request**

```json
{
  "orderId": "order_123",
  "amount": 2822.97
}
```

**Response (201)**

```json
{
  "success": true,
  "data": {
    "clientSecret": "pi_1234567890_secret_abcdefgh",
    "intentId": "pi_1234567890",
    "amount": 282297,
    "currency": "usd",
    "status": "requires_payment_method"
  }
}
```

---

### POST /payments/confirm

Confirm payment completion.

**Headers**

```http
Authorization: Bearer <token>
```

**Request**

```json
{
  "orderId": "order_123",
  "paymentIntentId": "pi_1234567890"
}
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "orderId": "order_123",
    "paymentStatus": "PAID",
    "status": "PAID",
    "updatedAt": "2024-01-01T00:00:00Z"
  }
}
```

---

## Review Endpoints

### POST /products/:id/reviews

Create product review.

**Headers**

```http
Authorization: Bearer <token>
```

**Request**

```json
{
  "rating": 5,
  "comment": "Excellent product! Highly recommended."
}
```

**Response (201)**

```json
{
  "success": true,
  "data": {
    "id": "rev_123",
    "productId": "prod_123",
    "userId": "user_123",
    "rating": 5,
    "comment": "Excellent product! Highly recommended.",
    "createdAt": "2024-01-01T00:00:00Z"
  }
}
```

**Validation**

- `rating`: Integer between 1 and 5, required
- `comment`: 0-500 characters

---

### GET /products/:id/reviews

Get product reviews.

**Query Parameters**

```
page=1
limit=10
sortBy=createdAt    # rating, createdAt
sortOrder=desc
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "items": [
      {
        "id": "rev_123",
        "rating": 5,
        "comment": "Excellent product!",
        "user": {
          "id": "user_123",
          "firstName": "John",
          "lastName": "Doe"
        },
        "createdAt": "2024-01-01T00:00:00Z"
      }
    ],
    "pagination": {
      "page": 1,
      "limit": 10,
      "total": 25,
      "pages": 3
    },
    "averageRating": 4.5,
    "totalReviews": 25
  }
}
```

---

## Category Endpoints

### GET /categories

List all product categories.

**Response (200)**

```json
{
  "success": true,
  "data": [
    {
      "id": "cat_123",
      "name": "Electronics",
      "slug": "electronics",
      "image": "https://cdn.example.com/electronics.jpg",
      "productCount": 45
    }
  ]
}
```

---

### GET /categories/:slug

Get category details with products.

**Request**

```http
GET /categories/electronics?page=1&limit=10
```

**Response (200)**

```json
{
  "success": true,
  "data": {
    "id": "cat_123",
    "name": "Electronics",
    "slug": "electronics",
    "image": "https://cdn.example.com/electronics.jpg",
    "products": [
      {
        "id": "prod_123",
        "name": "Gaming Laptop",
        "price": 1299.99
      }
    ],
    "pagination": {
      "page": 1,
      "limit": 10,
      "total": 45,
      "pages": 5
    }
  }
}
```

---

## Error Handling

### Common HTTP Status Codes

| Code | Meaning | Example |
|------|---------|---------|
| 200 | OK | Successful request |
| 201 | Created | Resource created successfully |
| 400 | Bad Request | Invalid input data |
| 401 | Unauthorized | Missing or invalid token |
| 403 | Forbidden | Insufficient permissions |
| 404 | Not Found | Resource doesn't exist |
| 409 | Conflict | Resource already exists |
| 422 | Unprocessable Entity | Validation error |
| 500 | Server Error | Internal server error |

### Error Response Example

```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Request validation failed",
    "details": {
      "email": ["Invalid email format"],
      "password": ["Password must be at least 8 characters"]
    }
  }
}
```

---

## Rate Limiting

API endpoints are rate limited per user:

- **Authenticated Users**: 100 requests per 15 minutes
- **Public Endpoints**: 30 requests per 15 minutes

Rate limit headers:

```http
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1672531200
```

---

## Testing with cURL

### Register User

```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "SecurePass123!",
    "firstName": "John",
    "lastName": "Doe"
  }'
```

### List Products

```bash
curl -X GET "http://localhost:5000/api/products?page=1&limit=10" \
  -H "Content-Type: application/json"
```

### Get Product

```bash
curl -X GET "http://localhost:5000/api/products/prod_123" \
  -H "Content-Type: application/json"
```

### Login

```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "user@example.com",
    "password": "SecurePass123!"
  }'
```

### Protected Endpoint (with token)

```bash
curl -X GET http://localhost:5000/api/auth/profile \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

---

## SDK Integration

### JavaScript/TypeScript

```typescript
import axios from 'axios';

const api = axios.create({
  baseURL: 'http://localhost:5000/api',
});

// Register
const { data } = await api.post('/auth/register', {
  email: 'user@example.com',
  password: 'SecurePass123!',
  firstName: 'John',
  lastName: 'Doe',
});

// Set token for authenticated requests
api.defaults.headers.common['Authorization'] = `Bearer ${data.token}`;

// Get products
const products = await api.get('/products', {
  params: { page: 1, limit: 10 },
});
```

---

## Postman Collection

Import the Postman collection for easy API testing:

1. Open Postman
2. Click "Import"
3. Paste this collection URL: `https://www.postman.com/collections/your-collection-id`
4. Start testing!

---

## API Changelog

### v1.0 (Current)

- Initial API release
- Authentication endpoints
- Product management
- Order management
- Shopping cart
- Product reviews
- Stripe payment integration (coming soon)

---

**Last Updated**: December 2024  
**Version**: 1.0  
**Maintainer**: CHETTAB Nazim


