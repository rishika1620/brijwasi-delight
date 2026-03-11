# API Integration Guide

This guide explains how to integrate the Flutter mobile app with the Brijwasi Delight backend services.

## Table of Contents
1. [Configuration](#configuration)
2. [API Endpoints](#api-endpoints)
3. [Authentication Flow](#authentication-flow)
4. [Error Handling](#error-handling)
5. [Example Implementations](#example-implementations)

---

## Configuration

### Step 1: Update API Base URL

Edit `lib/core/constants/app_constants.dart`:

```dart
class AppConstants {
  // For Android Emulator (localhost)
  static const String apiBaseUrl = 'http://10.0.2.2:8080/api';
  
  // For Physical Device (replace with your machine IP)
  // static const String apiBaseUrl = 'http://192.168.1.100:8080/api';
  
  // For Production
  // static const String apiBaseUrl = 'https://api.brijwasidelight.com/api';
}
```

### Step 2: Configure API Client

The `ApiClient` is already configured in `lib/core/services/api_client.dart`:

```dart
final apiClient = ApiClient();
apiClient.setAuthToken(token); // Set token after login
```

### Step 3: Verify Backend Services

Ensure all microservices are running:
- ✅ brijwasi-auth (port 8081)
- ✅ brijwasi-menu (port 8082)
- ✅ brijwasi-cart (port 8083)
- ✅ brijwasi-order (port 8084)
- ✅ brijwasi-payment (port 8085)
- ✅ brijwasi-gateway (port 8080 - main entry)

---

## API Endpoints

### Authentication Service

#### Login
```
POST /auth/login
Headers: Content-Type: application/json

Request Body:
{
  "email": "user@example.com",
  "password": "password123"
}

Response (200 OK):
{
  "token": "jwt_token_here",
  "refreshToken": "refresh_token_here",
  "user": {
    "id": "user_id",
    "email": "user@example.com",
    "name": "John Doe",
    "phone": "9876543210",
    "profileImage": null,
    "addresses": [],
    "createdAt": "2024-01-01T10:00:00Z"
  }
}
```

#### Register
```
POST /auth/register
Headers: Content-Type: application/json

Request Body:
{
  "email": "user@example.com",
  "password": "password123",
  "name": "John Doe",
  "phone": "9876543210"
}

Response (201 Created):
{
  "token": "jwt_token_here",
  "refreshToken": "refresh_token_here",
  "user": { ... }
}
```

#### Refresh Token
```
POST /auth/refresh
Headers: 
  Content-Type: application/json
  Authorization: Bearer refresh_token

Response (200 OK):
{
  "token": "new_jwt_token",
  "refreshToken": "new_refresh_token"
}
```

### Menu Service

#### Get Categories
```
GET /menu/categories
Headers: Authorization: Bearer token

Response (200 OK):
[
  {
    "id": "cat_1",
    "name": "Starters",
    "description": "Appetizers",
    "image": "url"
  },
  {
    "id": "cat_2",
    "name": "Main Course",
    "description": "Main dishes",
    "image": "url"
  }
]
```

#### Get Menu Items
```
GET /menu/items?category=cat_1&page=1&limit=20
Headers: Authorization: Bearer token

Response (200 OK):
{
  "items": [
    {
      "id": "item_1",
      "name": "Paneer Tikka",
      "description": "Cottage cheese in spices",
      "price": 249.00,
      "imageUrl": "url",
      "category": "cat_1",
      "rating": 4.5,
      "reviews": 150,
      "isVegetarian": true,
      "isSpicy": false,
      "tags": ["veg", "starter"],
      "customizations": [
        {
          "id": "custom_1",
          "name": "Size",
          "options": [
            {
              "id": "opt_1",
              "name": "Small",
              "price": 0
            },
            {
              "id": "opt_2",
              "name": "Large",
              "price": 50
            }
          ]
        }
      ]
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 150
  }
}
```

#### Search Items
```
GET /menu/items/search?q=paneer&page=1&limit=10
Headers: Authorization: Bearer token

Response (200 OK):
{
  "items": [ ... ],
  "pagination": { ... }
}
```

### Order Service

#### Create Order
```
POST /orders
Headers: 
  Content-Type: application/json
  Authorization: Bearer token

Request Body:
{
  "items": [
    {
      "menuItemId": "item_1",
      "quantity": 2,
      "customizations": [
        {
          "customizationId": "custom_1",
          "optionId": "opt_2"
        }
      ],
      "notes": "Extra spicy"
    }
  ],
  "deliveryAddressId": "addr_1",
  "paymentMethod": "card",
  "promoCode": "PROMO10"
}

Response (201 Created):
{
  "id": "order_1",
  "userId": "user_1",
  "items": [ ... ],
  "deliveryAddress": { ... },
  "subtotal": 498.00,
  "tax": 24.90,
  "deliveryCharge": 50.00,
  "discount": 49.80,
  "total": 523.10,
  "status": "CONFIRMED",
  "paymentMethod": "card",
  "isPaid": false,
  "createdAt": "2024-01-15T10:00:00Z",
  "statusUpdates": [
    {
      "status": "CONFIRMED",
      "timestamp": "2024-01-15T10:00:00Z",
      "message": "Order confirmed"
    }
  ]
}
```

#### Get Orders
```
GET /orders?status=CONFIRMED&page=1&limit=10
Headers: Authorization: Bearer token

Response (200 OK):
{
  "orders": [ ... ],
  "pagination": { ... }
}
```

#### Get Order Details
```
GET /orders/order_1
Headers: Authorization: Bearer token

Response (200 OK):
{
  "id": "order_1",
  "userId": "user_1",
  "items": [ ... ],
  "deliveryAddress": { ... },
  "subtotal": 498.00,
  "tax": 24.90,
  "deliveryCharge": 50.00,
  "discount": 49.80,
  "total": 523.10,
  "status": "ON_THE_WAY",
  "paymentMethod": "card",
  "isPaid": true,
  "createdAt": "2024-01-15T10:00:00Z",
  "deliveredAt": null,
  "statusUpdates": [ ... ],
  "deliveryPartner": {
    "id": "partner_1",
    "name": "Ramesh",
    "phone": "9876543210",
    "vehicle": "Bike",
    "location": {
      "latitude": 28.6139,
      "longitude": 77.2090
    }
  }
}
```

#### Cancel Order
```
POST /orders/order_1/cancel
Headers: Authorization: Bearer token

Response (200 OK):
{
  "id": "order_1",
  "status": "CANCELLED",
  "message": "Order cancelled successfully",
  "refundAmount": 523.10
}
```

### Payment Service

#### Create Payment Order
```
POST /payment/create-order
Headers: 
  Content-Type: application/json
  Authorization: Bearer token

Request Body:
{
  "orderId": "order_1",
  "amount": 523.10,
  "currency": "INR",
  "paymentMethod": "card"
}

Response (200 OK):
{
  "id": "razorpay_order_id",
  "amount": 52310, // in paise
  "currency": "INR",
  "receipt": "order_1",
  "status": "created"
}
```

#### Verify Payment
```
POST /payment/verify
Headers: 
  Content-Type: application/json
  Authorization: Bearer token

Request Body:
{
  "orderId": "order_1",
  "razorpayPaymentId": "pay_xxx",
  "razorpayOrderId": "order_xxx",
  "razorpaySignature": "signature_xxx"
}

Response (200 OK):
{
  "success": true,
  "message": "Payment verified",
  "orderId": "order_1",
  "paymentId": "payment_xxx"
}
```

### User Service

#### Get Profile
```
GET /profile
Headers: Authorization: Bearer token

Response (200 OK):
{
  "id": "user_1",
  "email": "user@example.com",
  "name": "John Doe",
  "phone": "9876543210",
  "profileImage": "url",
  "addresses": [ ... ],
  "createdAt": "2024-01-01T10:00:00Z"
}
```

#### Update Profile
```
PUT /profile
Headers: 
  Content-Type: application/json
  Authorization: Bearer token

Request Body:
{
  "name": "John Doe Updated",
  "phone": "9876543210",
  "profileImage": "new_url"
}

Response (200 OK):
{ ... updated user object ... }
```

#### Get Addresses
```
GET /profile/addresses
Headers: Authorization: Bearer token

Response (200 OK):
[
  {
    "id": "addr_1",
    "street": "123 Main St",
    "city": "New York",
    "state": "NY",
    "zipCode": "10001",
    "landmark": "Near Central Park",
    "latitude": 40.7128,
    "longitude": -74.0060,
    "isDefault": true,
    "addressType": "HOME"
  }
]
```

#### Add Address
```
POST /profile/addresses
Headers: 
  Content-Type: application/json
  Authorization: Bearer token

Request Body:
{
  "street": "456 Oak Ave",
  "city": "New York",
  "state": "NY",
  "zipCode": "10002",
  "landmark": "Near Times Square",
  "latitude": 40.7580,
  "longitude": -73.9855,
  "addressType": "WORK"
}

Response (201 Created):
{ ... address object ... }
```

---

## Authentication Flow

### Login Flow
```
1. User enters email & password
   ↓
2. POST /auth/login
   ↓
3. Receive JWT token + refresh token
   ↓
4. Save tokens in SharedPreferences
   ↓
5. Set Authorization header: "Bearer {token}"
   ↓
6. Navigate to Home screen
```

### Token Refresh Flow
```
1. API returns 401 Unauthorized
   ↓
2. Check refresh token expiry
   ↓
3. POST /auth/refresh (with refresh token)
   ↓
4. Receive new JWT token
   ↓
5. Save new token
   ↓
6. Retry original request
```

### Logout Flow
```
1. User taps logout
   ↓
2. Remove tokens from storage
   ↓
3. Clear user data
   ↓
4. Remove Authorization header
   ↓
5. Navigate to Login screen
```

---

## Error Handling

### Error Response Format
```json
{
  "status": 400,
  "code": "INVALID_REQUEST",
  "message": "Email already exists",
  "errors": [
    {
      "field": "email",
      "message": "Email must be unique"
    }
  ]
}
```

### Handling Errors in App

```dart
try {
  final response = await apiClient.post(
    '/auth/login',
    data: {'email': email, 'password': password}
  );
  
  if (response.statusCode == 200) {
    // Success
  }
} on DioException catch (e) {
  // Network error
  String errorMessage = 'Network error occurred';
  
  if (e.response != null) {
    // Server error
    errorMessage = e.response?.data['message'] ?? 'Server error';
  }
  
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(errorMessage))
  );
}
```

### HTTP Status Codes
- `200` - Success
- `201` - Created
- `400` - Bad Request (validation error)
- `401` - Unauthorized (invalid token)
- `403` - Forbidden (no permission)
- `404` - Not Found
- `500` - Server Error

---

## Example Implementations

### Example 1: Login Implementation

```dart
// In auth_provider.dart

Future<bool> login({
  required String email,
  required String password,
}) async {
  _isLoading = true;
  _error = null;
  notifyListeners();

  try {
    final response = await _apiClient.post(
      AppConstants.loginEndpoint,
      data: {
        'email': email,
        'password': password,
      },
    );

    if (response.statusCode == 200) {
      final data = response.data;
      
      // Save token
      _token = data['token'] as String;
      await _storageService.saveToken(_token!);
      
      // Save refresh token
      final refreshToken = data['refreshToken'] as String;
      await _storageService.saveRefreshToken(refreshToken);
      
      // Save user
      _user = User.fromJson(data['user']);
      await _storageService.saveUser(_user!);
      
      // Set auth header
      _apiClient.setAuthToken(_token!);
      
      _isAuthenticated = true;
      notifyListeners();
      return true;
    }
    
    return false;
  } on DioException catch (e) {
    _error = e.response?.data['message'] ?? 'Login failed';
    notifyListeners();
    return false;
  }
}
```

### Example 2: Create Menu Provider

```dart
// lib/core/providers/menu_provider.dart

import 'package:flutter/material.dart';
import '../models/menu_model.dart';
import '../services/api_client.dart';

class MenuProvider extends ChangeNotifier {
  final ApiClient _apiClient;
  
  List<MenuItem> items = [];
  List<String> categories = [];
  bool isLoading = false;
  String? error;
  
  MenuProvider({required ApiClient apiClient}) : _apiClient = apiClient;
  
  // Fetch categories
  Future<void> fetchCategories() async {
    isLoading = true;
    error = null;
    notifyListeners();
    
    try {
      final response = await _apiClient.get('/menu/categories');
      
      if (response.statusCode == 200) {
        final data = response.data as List;
        categories = data.map((e) => e['name'] as String).toList();
      }
    } catch (e) {
      error = 'Failed to load categories';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  
  // Fetch menu items
  Future<void> fetchMenuItems(String? category) async {
    isLoading = true;
    error = null;
    notifyListeners();
    
    try {
      final queryParams = category != null ? {'category': category} : null;
      final response = await _apiClient.get(
        '/menu/items',
        queryParameters: queryParams,
      );
      
      if (response.statusCode == 200) {
        final data = response.data['items'] as List;
        items = data
            .map((e) => MenuItem.fromJson(e as Map<String, dynamic>))
            .toList();
      }
    } catch (e) {
      error = 'Failed to load menu items';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
```

### Example 3: Create Order

```dart
// In checkout_provider.dart or order_repository.dart

Future<Order> createOrder({
  required List<CartItem> items,
  required Address deliveryAddress,
  required String paymentMethod,
}) async {
  try {
    final response = await _apiClient.post(
      '/orders',
      data: {
        'items': items.map((item) => {
          'menuItemId': item.menuItemId,
          'quantity': item.quantity,
          'customizations': item.selectedCustomizations.map((c) => {
            'customizationId': c.customizationId,
            'optionId': c.optionId,
          }).toList(),
          'notes': item.notes,
        }).toList(),
        'deliveryAddressId': deliveryAddress.id,
        'paymentMethod': paymentMethod,
      },
    );
    
    if (response.statusCode == 201) {
      return Order.fromJson(response.data);
    }
    
    throw Exception('Failed to create order');
  } on DioException catch (e) {
    throw Exception(e.response?.data['message'] ?? 'Order creation failed');
  }
}
```

---

## Testing API Integration

### Using Postman
1. Import API endpoints
2. Set authorization headers
3. Test each endpoint
4. Verify response formats

### Mock API for Development
If backend is not ready, use mock data:

```dart
// lib/core/services/mock_api_client.dart

class MockApiClient implements ApiClient {
  @override
  Future<Response> get(String path, {...}) async {
    // Return mock data based on path
    if (path.contains('categories')) {
      return Response(
        data: [
          {'id': '1', 'name': 'Starters'},
          {'id': '2', 'name': 'Main Course'},
        ],
        statusCode: 200,
        requestOptions: RequestOptions(path: path),
      );
    }
    // ... handle other paths
  }
}
```

---

## Performance Tips

1. **Implement Caching**
   ```dart
   static const Duration cacheDuration = Duration(minutes: 5);
   ```

2. **Use Pagination**
   ```dart
   /menu/items?page=1&limit=20
   ```

3. **Lazy Load Images**
   ```dart
   CachedNetworkImage(imageUrl: url)
   ```

4. **Request Timeout**
   ```dart
   static const Duration apiTimeout = Duration(seconds: 30);
   ```

---

## Troubleshooting

### Issue: "API not connecting"
- ✓ Check API URL in constants
- ✓ Verify backend is running
- ✓ Check network connectivity
- ✓ Review Logcat for errors

### Issue: "401 Unauthorized"
- ✓ Token may have expired
- ✓ Refresh token mechanism
- ✓ Re-login if necessary
- ✓ Clear cache and retry

### Issue: "CORS Error"
- ✓ Ensure backend CORS is configured
- ✓ Check allowed origins
- ✓ Verify headers are correct

---

For API design questions or issues, contact the backend team.
