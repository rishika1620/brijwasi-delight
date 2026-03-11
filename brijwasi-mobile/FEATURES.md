# Feature Implementation Guide

This document provides implementation details for each feature in the Brijwasi Delight mobile app.

## Table of Contents

1. [Authentication](#authentication)
2. [Menu & Items](#menu--items)
3. [Shopping Cart](#shopping-cart)
4. [Checkout & Payment](#checkout--payment)
5. [Orders](#orders)
6. [Notifications](#notifications)
7. [Profile](#profile)

---

## Authentication

### Overview
User authentication using JWT tokens with email/password.

### Files
- `lib/features/auth/presentation/screens/login_screen.dart`
- `lib/features/auth/presentation/screens/register_screen.dart`
- `lib/core/providers/auth_provider.dart`

### Implementation Status
- ✅ Login screen with email/password validation
- ✅ Registration screen with form validation
- ✅ JWT token management
- ✅ Auth provider with state management
- ⏳ Email verification (future)
- ⏳ Social login (future)

### Key Methods
```dart
// Login
authProvider.login(email: 'user@email.com', password: 'password')

// Register
authProvider.register(
  email: 'user@email.com',
  password: 'password',
  name: 'John Doe',
  phone: '9876543210'
)

// Logout
authProvider.logout()

// Update Profile
authProvider.updateProfile(updatedUser: user)
```

### API Endpoints
- `POST /auth/login` - User login
- `POST /auth/register` - User registration
- `POST /auth/refresh` - Token refresh

---

## Menu & Items

### Overview
Browse food menu items organized by categories.

### Current Implementation
- Basic home screen with placeholder categories
- Featured items display
- Search bar (UI ready, API integration pending)

### Files to Create/Update
- `lib/features/menu/data/menu_repository.dart` - API calls
- `lib/features/menu/presentation/screens/menu_screen.dart` - Menu list
- `lib/features/menu/presentation/widgets/menu_item_card.dart` - Item card
- `lib/core/providers/menu_provider.dart` - State management

### Implementation Plan
```dart
// Example MenuProvider methods
class MenuProvider extends ChangeNotifier {
  List<MenuItem> items = [];
  List<String> categories = [];
  String? selectedCategory;
  bool isLoading = false;

  Future<void> fetchCategories();
  Future<void> fetchMenuItems(String? category);
  Future<void> searchItems(String query);
  Future<MenuItem> getItemDetails(String itemId);
}
```

### API Endpoints
- `GET /menu/categories` - Get all categories
- `GET /menu/items?category=<id>` - Get items by category
- `GET /menu/items/search?q=<query>` - Search items
- `GET /menu/items/<id>` - Get item details

---

## Shopping Cart

### Overview
Manage items in shopping cart with customizations.

### Current Implementation
- ✅ Cart provider with add/remove/update quantity
- ✅ Cart display screen
- ✅ Customization support
- ✅ Persistent storage

### Files
- `lib/core/providers/cart_provider.dart`
- `lib/features/cart/presentation/screens/cart_screen.dart`

### Key Methods
```dart
// Add item with customizations
cartProvider.addItem(
  menuItem: item,
  quantity: 1,
  selectedCustomizations: customizations,
  notes: 'Extra spicy'
)

// Update quantity
cartProvider.updateQuantity(cartItemId, 3)

// Remove item
cartProvider.removeItem(cartItemId)

// Update notes
cartProvider.updateNotes(cartItemId, 'notes')

// Get total
double total = cartProvider.totalPrice
```

### Features
- Add items with customizations
- Adjust quantities
- Remove items
- Special instructions per item
- Real-time price calculation
- Persistent storage

---

## Checkout & Payment

### Overview
Complete purchase with address selection and payment processing.

### Current Implementation
- ✅ Checkout screen layout
- ✅ Payment method selection (UI)
- ⏳ Address selection
- ⏳ Payment integration (Razorpay)
- ⏳ Order creation API call

### Files to Update
- `lib/features/checkout/data/checkout_repository.dart` - API calls
- `lib/features/checkout/presentation/screens/checkout_screen.dart`
- `lib/core/providers/checkout_provider.dart` - State

### Implementation Plan
```dart
class CheckoutProvider extends ChangeNotifier {
  Address? selectedAddress;
  String paymentMethod = 'card'; // card, upi, cod
  double subtotal = 0;
  double tax = 0;
  double deliveryCharge = 50;
  
  Future<void> fetchUserAddresses();
  Future<void> selectAddress(Address address);
  Future<Order> placeOrder();
  Future<void> processPayment(String amount);
}
```

### Payment Methods
1. **Card** - Razorpay integration
2. **UPI** - Razorpay UPI gateway
3. **Cash on Delivery** - No processing

### API Endpoints
- `POST /checkout/validate` - Validate cart & address
- `POST /orders` - Create order
- `POST /payment/create-order` - Create payment order
- `POST /payment/verify` - Verify payment

---

## Orders

### Overview
View and track customer orders.

### Current Implementation
- ✅ Orders list screen (current & history tabs)
- ✅ Order status display with colors
- ⏳ Order details screen
- ⏳ Real-time status updates
- ⏳ Order tracking with maps

### Files to Create/Update
- `lib/features/orders/data/orders_repository.dart`
- `lib/features/orders/presentation/screens/order_details_screen.dart`
- `lib/core/providers/orders_provider.dart`

### Implementation Plan
```dart
class OrdersProvider extends ChangeNotifier {
  List<Order> currentOrders = [];
  List<Order> orderHistory = [];
  Order? selectedOrder;
  bool isLoading = false;

  Future<void> fetchCurrentOrders();
  Future<void> fetchOrderHistory();
  Future<Order> getOrderDetails(String orderId);
  Future<void> cancelOrder(String orderId);
  Stream<Order> watchOrderStatus(String orderId);
}
```

### Order Status Flow
```
CONFIRMED → PREPARING → PACKED → ON_THE_WAY → DELIVERED
     ↓
  CANCELLED (from any state)
```

### API Endpoints
- `GET /orders` - Get user orders (with filters)
- `GET /orders/<id>` - Get order details
- `GET /orders/<id>/status` - Get order status
- `POST /orders/<id>/cancel` - Cancel order
- `WebSocket /orders/<id>/status` - Real-time updates

---

## Notifications

### Overview
Receive order updates and promotional notifications.

### Current Implementation
- ⏳ Notifications screen
- ⏳ Firebase Cloud Messaging setup
- ⏳ Push notifications
- ⏳ Notification preferences

### Files to Create
- `lib/features/notification/data/notification_repository.dart`
- `lib/features/notification/presentation/screens/notifications_screen.dart`
- `lib/core/providers/notification_provider.dart`
- `lib/core/services/firebase_service.dart`

### Implementation Plan
```dart
class NotificationProvider extends ChangeNotifier {
  List<Notification> notifications = [];
  int unreadCount = 0;

  Future<void> fetchNotifications();
  Future<void> markAsRead(String notificationId);
  Future<void> deleteNotification(String notificationId);
  void setupPushNotifications();
}
```

### Features
- In-app notification center
- Push notifications for order updates
- Notification preferences
- Sound/vibration settings
- Notification history

### Setup Firebase
1. Create Firebase project
2. Add Firebase to Android app
3. Generate authentication keys
4. Setup FCM tokens

---

## Profile

### Overview
Manage user profile, addresses, and settings.

### Current Implementation
- ✅ Profile screen layout
- ✅ User info display
- ✅ Menu options
- ⏳ Edit profile
- ⏳ Address management
- ⏳ Payment methods
- ⏳ Preferences

### Files to Create/Update
- `lib/features/profile/data/profile_repository.dart`
- `lib/features/profile/presentation/screens/edit_profile_screen.dart`
- `lib/features/profile/presentation/screens/addresses_screen.dart`
- `lib/core/providers/profile_provider.dart`

### Implementation Plan
```dart
class ProfileProvider extends ChangeNotifier {
  User? user;
  List<Address> addresses = [];
  List<PaymentMethod> paymentMethods = [];
  bool isLoading = false;

  Future<void> fetchProfile();
  Future<void> updateProfile(User updatedUser);
  Future<void> addAddress(Address address);
  Future<void> updateAddress(Address address);
  Future<void> deleteAddress(String addressId);
  Future<void> setDefaultAddress(String addressId);
}
```

### API Endpoints
- `GET /profile` - Get user profile
- `PUT /profile` - Update profile
- `GET /addresses` - Get user addresses
- `POST /addresses` - Add new address
- `PUT /addresses/<id>` - Update address
- `DELETE /addresses/<id>` - Delete address
- `PUT /addresses/<id>/default` - Set default address

---

## Implementation Checklist

### Phase 1 (Core)
- [x] Project setup
- [x] Theme & styling
- [x] Authentication UI
- [x] State management setup
- [x] API client
- [x] Local storage

### Phase 2 (Menu & Cart)
- [ ] Menu service & repository
- [ ] Menu provider
- [ ] Search functionality
- [ ] Item details screen
- [ ] Customizations UI

### Phase 3 (Checkout & Orders)
- [ ] Checkout service
- [ ] Address management
- [ ] Payment integration
- [ ] Orders provider
- [ ] Order details screen
- [ ] Real-time tracking

### Phase 4 (Advanced)
- [ ] Notifications & FCM
- [ ] Profile management
- [ ] Favorites/Wishlist
- [ ] Reviews & ratings
- [ ] Referral system

---

## Best Practices

### State Management
- Keep state in appropriate provider
- Use ChangeNotifier for mutable state
- Avoid prop drilling
- Use Consumer for rebuilds

### API Integration
- Always handle errors
- Implement retry logic
- Cache data when appropriate
- Use pagination for lists

### UI/UX
- Responsive design
- Proper error messages
- Loading states
- Empty states
- Smooth animations

### Performance
- Lazy load images
- Pagination for large lists
- Efficient rebuilds
- Proper cleanup

---

## Testing

Each feature should have:
- Unit tests for providers
- Widget tests for screens
- Integration tests for API calls

```bash
# Run all tests
flutter test

# Run specific test
flutter test test/features/auth/

# Generate coverage
flutter test --coverage
```

---

## Deployment

Before release:
1. Update version in `pubspec.yaml`
2. Run `flutter analyze`
3. Run all tests
4. Build APK: `flutter build apk --release`
5. Test on multiple devices
6. Submit to Play Store

---

For questions or clarifications, contact the development team.
