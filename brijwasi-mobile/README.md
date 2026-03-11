# Brijwasi Delight - Flutter Mobile App

A modern, feature-rich Flutter application for the Brijwasi Delight food delivery service on Android.

## Features

- 🔐 **Authentication**: Login and registration with JWT-based authentication
- 🏠 **Home Screen**: Browse menu categories and featured items
- 🛒 **Shopping Cart**: Add/remove items with customizations
- 📦 **Checkout**: Multiple payment methods (Card, UPI, Cash on Delivery)
- 📋 **Order Management**: Track current and past orders
- 👤 **User Profile**: Manage profile, addresses, and preferences
- 📱 **Responsive Design**: Optimized for Android devices
- 🎨 **Modern UI**: Clean, minimal design following Brijwasi theme

## Tech Stack

- **Flutter**: 3.13.0+
- **State Management**: Provider
- **API Client**: Dio
- **Local Storage**: SharedPreferences & Hive
- **Payment Integration**: Razorpay
- **Push Notifications**: Firebase Cloud Messaging
- **UI Components**: Material Design 3

## Project Structure

```
lib/
├── core/
│   ├── constants/          # App constants
│   ├── models/            # Data models
│   ├── providers/         # State management
│   ├── services/          # API & storage services
│   ├── theme/             # Theme configuration
│   └── utils/             # Utility functions
├── features/
│   ├── auth/              # Authentication feature
│   ├── home/              # Home & menu feature
│   ├── cart/              # Shopping cart
│   ├── checkout/          # Checkout process
│   ├── orders/            # Order management
│   ├── notification/      # Notifications
│   └── profile/           # User profile
├── shared/
│   ├── components/        # Reusable components
│   └── widgets/           # Custom widgets
└── main.dart              # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK: 3.13.0 or higher
- Dart SDK: 3.2.0 or higher
- Android Studio or VS Code
- Android API Level 21+ (for Android device/emulator)

### Installation

1. **Clone the repository**:
   ```bash
   cd d:\BrijwasiDelight\brijwasi-mobile
   ```

2. **Get dependencies**:
   ```bash
   flutter pub get
   ```

3. **Configure API URL**:
   - Update `lib/core/constants/app_constants.dart`
   - Set `apiBaseUrl` to your backend server

4. **Run the app**:
   ```bash
   flutter run
   ```

## Features Documentation

### Authentication

- JWT-based token authentication
- Secure token storage using SharedPreferences
- Auto-refresh tokens on expiry
- Protected route guards

### Menu & Shopping

- Browse items by category
- Search functionality
- Item customizations (toppings, sizes, etc.)
- Add to cart with quantity management

### Cart & Checkout

- Persistent cart storage
- Price calculation with taxes
- Multiple delivery address support
- Multiple payment methods

### Orders

- Real-time order status tracking
- Order history
- Order details and timeline
- Order cancellation support

### Profile

- User information management
- Address book management
- Favorite items
- Order history

## API Integration

The app connects to the backend microservices:

- **Auth Service**: Login, registration, token refresh
- **Menu Service**: Fetch menu items and categories
- **Order Service**: Create and fetch orders
- **Payment Service**: Process payments
- **Notification Service**: Receive order updates

## Configuration

### Environment Setup

Edit `lib/core/constants/app_constants.dart`:

```dart
// Android Emulator
static const String apiBaseUrl = 'http://10.0.2.2:8080/api';

// Physical Device (replace with your machine IP)
static const String apiBaseUrl = 'http://192.168.x.x:8080/api';
```

### Firebase Setup (Optional)

For push notifications:

1. Create a Firebase project
2. Generate Android signing configuration
3. Update `android/app/build.gradle`

## Build & Release

### Debug Build
```bash
flutter build apk --debug
```

### Release Build
```bash
flutter build apk --release
```

### App Bundle (for Play Store)
```bash
flutter build appbundle
```

## Development Guidelines

### Code Style

- Follow Dart style guide
- Use meaningful variable names
- Add comments for complex logic
- Keep functions small and focused

### State Management

- Use Provider for state management
- Keep state in appropriate providers
- Avoid prop drilling
- Use Consumer for rebuilds

### Error Handling

- Always handle network errors
- Show user-friendly error messages
- Log errors for debugging
- Implement retry logic where needed

### Testing

```bash
# Run unit tests
flutter test

# Run with coverage
flutter test --coverage
```

## Troubleshooting

### Common Issues

1. **API Connection Failed**
   - Check API URL in constants
   - Ensure backend server is running
   - Verify network connectivity

2. **Token Expired**
   - App automatically refreshes tokens
   - Clear app cache if issues persist

3. **Build Errors**
   - Run `flutter clean` && `flutter pub get`
   - Update Flutter SDK
   - Check Android SDK versions

## Contributing

1. Create a feature branch
2. Make your changes
3. Test thoroughly
4. Submit a pull request

## Future Enhancements

- [ ] Real-time order tracking with Google Maps
- [ ] In-app chat with restaurant support
- [ ] Loyalty program integration
- [ ] Social sharing features
- [ ] Offline mode support
- [ ] Dark theme
- [ ] Multiple language support

## Performance Optimization

- Image caching with `cached_network_image`
- Pagination for large lists
- Lazy loading of items
- Efficient state management with Provider

## Security

- Token-based authentication
- Secure local storage
- HTTPS only for API calls
- Input validation on forms
- No sensitive data in logs

## Support

For issues and feature requests, contact the development team or create an issue in the repository.

## License

Proprietary - Brijwasi Delight
