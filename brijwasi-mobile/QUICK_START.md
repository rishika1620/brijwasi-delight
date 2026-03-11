# Quick Start Guide - Brijwasi Delight Mobile App

## Prerequisites

- Flutter SDK 3.13.0 or higher
- Dart SDK 3.2.0 or higher
- Android Studio or VS Code with Flutter extension
- Git

## Installation Steps

### 1. Install Flutter (if not already installed)

```bash
# Download Flutter from https://flutter.dev/docs/get-started/install

# Add Flutter to PATH (Windows):
setx PATH "%PATH%;C:\path\to\flutter\bin"

# Verify installation
flutter --version
dart --version
```

### 2. Setup Android Development

```bash
# Install Android Studio
# Open Android Studio and install:
# - Android SDK Platform 33+
# - Android Emulator
# - Android SDK Tools

flutter doctor
```

### 3. Clone and Setup the Project

```bash
cd d:\BrijwasiDelight\brijwasi-mobile

# Get all dependencies
flutter pub get

# Upgrade Flutter (optional)
flutter upgrade
```

### 4. Configure Backend API

Edit `lib/core/constants/app_constants.dart`:

```dart
// For Android Emulator (local machine)
static const String apiBaseUrl = 'http://10.0.2.2:8080/api';

// For Physical Device (replace X.X.X.X with your machine IP)
static const String apiBaseUrl = 'http://192.168.X.X:8080/api';
```

### 5. Run the App

```bash
# Using Android Emulator
flutter run

# Or specify a device
flutter run -d <device_id>

# List available devices
flutter devices

# Run in release mode (faster performance)
flutter run --release
```

## Project Structure Overview

```
brijwasi-mobile/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── core/                     # Core functionality
│   │   ├── constants/            # App constants
│   │   ├── models/              # Data models
│   │   ├── providers/           # State management (Provider)
│   │   ├── services/            # API & storage services
│   │   ├── theme/               # Theme & styling
│   │   └── utils/               # Utilities
│   ├── features/                 # Feature modules
│   │   ├── auth/                # Login/Register
│   │   ├── home/                # Home & menu
│   │   ├── cart/                # Shopping cart
│   │   ├── checkout/            # Checkout process
│   │   ├── orders/              # Order management
│   │   ├── notification/        # Notifications
│   │   └── profile/             # User profile
│   └── shared/                   # Shared widgets
├── assets/                       # Images, fonts, etc.
├── android/                      # Android-specific code
├── pubspec.yaml                 # Dependencies
└── README.md                     # Full documentation
```

## Key Features

### 1. Authentication
- Login with email/password
- Register new account
- JWT token management
- Auto-logout on token expiry

### 2. Menu & Items
- Browse menu by categories
- Search items
- View item details
- Customization options

### 3. Shopping Cart
- Add/remove items
- Update quantities
- View cart total
- Notes per item

### 4. Checkout
- Select delivery address
- Choose payment method
- Review order
- Place order

### 5. Orders
- View current orders
- Track order status
- View order history
- Order details

### 6. Profile
- View/edit profile
- Manage addresses
- View order history
- Logout

## Common Commands

```bash
# Clean and rebuild
flutter clean
flutter pub get

# Run app
flutter run

# Run in debug mode
flutter run -d emulator-5554 --debug

# Run in release mode
flutter run -d emulator-5554 --release

# Build APK
flutter build apk --release

# Build AAB (for Play Store)
flutter build appbundle

# Check code
flutter analyze

# Format code
flutter format lib/

# Generate models (if using json_serializable)
flutter pub run build_runner build

# Run tests
flutter test
```

## Debugging

### Enable verbose logging
```bash
flutter run -v
```

### Android logcat
```bash
adb logcat -s flutter
```

### Use DevTools
```bash
flutter pub global activate devtools
devtools
```

## Testing on Device

### Connect Physical Device
```bash
# Enable USB Debugging on device
# Connect device via USB

adb devices
flutter run
```

### Create Emulator
```bash
flutter emulators
flutter emulators create --name test_emulator
flutter emulators launch test_emulator
flutter run
```

## Troubleshooting

### Issue: "android/build.gradle not found"
```bash
flutter clean
cd android
./gradlew clean
cd ..
flutter pub get
```

### Issue: "Gradle build failed"
```bash
flutter clean
flutter pub get
flutter run --verbose
```

### Issue: "API Connection Failed"
- Check API URL in `app_constants.dart`
- Ensure backend server is running
- For emulator: use `10.0.2.2` for localhost
- For device: use machine IP address

### Issue: "Build cache issues"
```bash
flutter clean
rm -rf build/
flutter pub get
flutter run
```

## Development Workflow

1. **Feature Development**
   - Create feature branch
   - Implement feature
   - Test thoroughly
   - Format code: `flutter format lib/`
   - Analyze code: `flutter analyze`

2. **State Management**
   - Use Provider for global state
   - Keep state organized
   - Use ChangeNotifier for mutable state
   - Use Consumer for rebuilds

3. **Code Quality**
   - Follow Dart style guide
   - Add comments for complex logic
   - Handle errors properly
   - Test on different devices

## Next Steps

1. Run `flutter run` to start developing
2. Check out [Feature Documentation](./features/) for detailed info
3. Review [API Integration Guide](./API_INTEGRATION.md) for backend
4. Read [Contributing Guide](./CONTRIBUTING.md) for best practices

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [Provider Documentation](https://pub.dev/packages/provider)
- [Material Design](https://material.io/design)

## Support

For issues or questions:
1. Check the README.md
2. Review error messages carefully
3. Check Flutter version: `flutter --version`
4. Run `flutter doctor` to diagnose issues
5. Contact development team

## Tips & Tricks

- **Hot Reload**: Press `r` in terminal to reload without rebuilding
- **Hot Restart**: Press `R` to restart app
- **DevTools**: Press `d` to open DevTools
- **Quit**: Press `q` to quit
- **Performance**: Run in release mode for better performance
- **Memory**: Use `flutter run --trace-startup` to check startup time

Happy coding! 🎉
