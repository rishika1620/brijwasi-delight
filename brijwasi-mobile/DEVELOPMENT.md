# Development Guide - Brijwasi Delight Mobile

This guide provides best practices and workflows for developing the Brijwasi Delight Flutter mobile application.

## Table of Contents

1. [Development Environment Setup](#development-environment-setup)
2. [Code Structure & Organization](#code-structure--organization)
3. [Naming Conventions](#naming-conventions)
4. [State Management Patterns](#state-management-patterns)
5. [Working with Features](#working-with-features)
6. [Git Workflow](#git-workflow)
7. [Code Quality](#code-quality)
8. [Testing Strategy](#testing-strategy)
9. [Performance Optimization](#performance-optimization)
10. [Debugging Tips](#debugging-tips)

---

## Development Environment Setup

### Required Tools

```bash
# Install Flutter
git clone https://github.com/flutter/flutter.git
export PATH="$PATH:`pwd`/flutter/bin"

# Install Android Studio
# Download from https://developer.android.com/studio

# Initialize Flutter
flutter doctor

# Install dependencies
cd d:\BrijwasiDelight\brijwasi-mobile
flutter pub get
```

### IDE Setup

**VS Code Extensions**
- Flutter
- Dart
- pubspec assist

**Android Studio Plugins**
- Flutter
- Dart

### Device Setup

**Emulator**
```bash
flutter emulators
flutter emulators create --name test_emulator
flutter emulators launch test_emulator
```

**Physical Device**
```bash
# Enable USB Debugging
# Connect device
adb devices
flutter run
```

---

## Code Structure & Organization

### Folder Organization

**By Feature** (Recommended)
```
features/
├── auth/
│   ├── data/
│   │   └── repositories.dart
│   ├── presentation/
│   │   ├── screens/
│   │   ├── widgets/
│   │   └── providers/
│   └── models/
```

**By Layer**
```
core/
├── models/
├── services/
├── providers/
└── utils/
```

### File Naming

- `snake_case.dart` for files
- `CamelCase` for classes
- `camelCase` for variables/functions
- `UPPER_CASE` for constants

### Imports Organization

```dart
// 1. Dart imports
import 'dart:async';
import 'dart:convert';

// 2. Flutter imports
import 'package:flutter/material.dart';

// 3. Package imports
import 'package:provider/provider.dart';
import 'package:dio/dio.dart';

// 4. Relative imports
import '../../core/models/user_model.dart';
import '../widgets/custom_button.dart';
```

---

## Naming Conventions

### Dart Style Guide

```dart
// Classes - PascalCase
class UserProfile { }
class AuthProvider extends ChangeNotifier { }

// Constants - camelCase (in classes) or UPPER_CASE (top-level)
const String apiKey = 'key123';
const double appPadding = 16.0;

// Variables/Functions - camelCase
String userName = 'John';
void fetchUserData() { }
int calculateTotal(List<int> items) => items.fold(0, (a, b) => a + b);

// Private - prefix with underscore
class _PrivateClass { }
String _privateVariable = 'value';
void _privateMethod() { }

// Enums - PascalCase for enum, camelCase for values
enum OrderStatus { pending, confirmed, shipped, delivered }

// Booleans - prefix with 'is' or 'has'
bool isLoading = false;
bool hasError = false;
```

### Asset Naming

```
assets/
├── images/
│   ├── ic_home.png
│   ├── ic_cart.png
│   └── bg_splash.png
├── icons/
│   └── custom_icons.ttf
└── fonts/
    └── Poppins-Bold.ttf
```

---

## State Management Patterns

### Using ChangeNotifier

```dart
class CartProvider extends ChangeNotifier {
  List<CartItem> _items = [];
  
  List<CartItem> get items => _items;
  
  void addItem(CartItem item) {
    _items.add(item);
    notifyListeners(); // Always notify after changes
  }
  
  void removeItem(String id) {
    _items.removeWhere((item) => item.id == id);
    notifyListeners();
  }
  
  // Computed properties
  int get totalItems => _items.length;
  double get totalPrice => _items.fold(0, (sum, item) => sum + item.price);
}
```

### Using Consumer

```dart
// Single provider
Consumer<CartProvider>(
  builder: (context, cartProvider, child) {
    return Text('Items: ${cartProvider.totalItems}');
  },
)

// Multiple providers
Consumer2<AuthProvider, CartProvider>(
  builder: (context, authProvider, cartProvider, child) {
    return Text('${authProvider.user?.name} - Items: ${cartProvider.totalItems}');
  },
)
```

### Accessing Providers

```dart
// Read only
final cartProvider = context.read<CartProvider>();

// Listen to changes
final cartProvider = context.watch<CartProvider>();

// In provider
Provider.of<CartProvider>(context, listen: false).addItem(item);
```

---

## Working with Features

### Creating a New Feature

**1. Create directory structure**
```
features/new_feature/
├── data/
│   └── new_feature_repository.dart
├── presentation/
│   ├── screens/
│   │   └── new_feature_screen.dart
│   └── widgets/
│       └── custom_widget.dart
└── models/
    └── new_feature_model.dart
```

**2. Create model**
```dart
// lib/features/new_feature/models/new_feature_model.dart
class NewFeatureItem {
  final String id;
  final String name;
  
  NewFeatureItem({required this.id, required this.name});
  
  factory NewFeatureItem.fromJson(Map<String, dynamic> json) {
    return NewFeatureItem(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );
  }
  
  Map<String, dynamic> toJson() => {'id': id, 'name': name};
}
```

**3. Create repository**
```dart
// lib/features/new_feature/data/new_feature_repository.dart
class NewFeatureRepository {
  final ApiClient _apiClient;
  
  NewFeatureRepository({required ApiClient apiClient}) : _apiClient = apiClient;
  
  Future<List<NewFeatureItem>> fetchItems() async {
    try {
      final response = await _apiClient.get('/new-feature/items');
      if (response.statusCode == 200) {
        final items = (response.data as List)
            .map((e) => NewFeatureItem.fromJson(e))
            .toList();
        return items;
      }
      throw Exception('Failed to fetch items');
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }
}
```

**4. Create provider**
```dart
// lib/core/providers/new_feature_provider.dart
class NewFeatureProvider extends ChangeNotifier {
  final NewFeatureRepository _repository;
  
  List<NewFeatureItem> _items = [];
  bool _isLoading = false;
  String? _error;
  
  NewFeatureProvider({required NewFeatureRepository repository}) 
    : _repository = repository;
  
  List<NewFeatureItem> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  Future<void> loadItems() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _items = await _repository.fetchItems();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
```

**5. Create screen**
```dart
// lib/features/new_feature/presentation/screens/new_feature_screen.dart
class NewFeatureScreen extends StatefulWidget {
  const NewFeatureScreen({Key? key}) : super(key: key);

  @override
  State<NewFeatureScreen> createState() => _NewFeatureScreenState();
}

class _NewFeatureScreenState extends State<NewFeatureScreen> {
  @override
  void initState() {
    super.initState();
    context.read<NewFeatureProvider>().loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Feature')),
      body: Consumer<NewFeatureProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (provider.error != null) {
            return Center(child: Text('Error: ${provider.error}'));
          }
          
          return ListView.builder(
            itemCount: provider.items.length,
            itemBuilder: (context, index) {
              final item = provider.items[index];
              return ListTile(title: Text(item.name));
            },
          );
        },
      ),
    );
  }
}
```

---

## Git Workflow

### Branch Naming

```
feature/<name>        - New feature
bugfix/<name>         - Bug fix
refactor/<name>       - Code refactoring
docs/<name>           - Documentation
chore/<name>          - Build, CI, etc.
```

### Commit Messages

```
Format: <type>(<scope>): <subject>

type: feat, fix, docs, style, refactor, perf, test, chore
scope: auth, menu, cart, checkout, etc.
subject: present tense, imperative mood (max 50 chars)

Example:
feat(auth): implement JWT token refresh
fix(cart): prevent duplicate items
docs(api): add endpoint documentation
```

### Git Workflow Example

```bash
# Create feature branch
git checkout -b feature/add-favorites

# Make changes
# Commit regularly
git add .
git commit -m "feat(menu): add favorites functionality"

# Push to remote
git push origin feature/add-favorites

# Create Pull Request
# Wait for review
# Merge after approval
```

---

## Code Quality

### Code Style

```dart
// ✅ Good
void calculateTotal() {
  final items = cart.items;
  final total = items.fold(0.0, (sum, item) => sum + item.price);
  return total;
}

// ❌ Bad
void calculate() {
  var i = cart.items;
  var t = i.fold(0.0, (s, it) => s + it.price);
  return t;
}
```

### Use of const

```dart
// ✅ Use const for immutable objects
const Text('Hello')
const Icon(Icons.home)
const SizedBox(height: 16)

// ❌ Avoid recreating widgets
Text('Hello') // Creates new instance every rebuild
Icon(Icons.home)
SizedBox(height: 16)
```

### Error Handling

```dart
// ✅ Good error handling
try {
  final data = await apiClient.get('/endpoint');
  setState(() => _items = data);
} on DioException catch (e) {
  _showErrorDialog(e.response?.data['message'] ?? 'Network error');
} catch (e) {
  _showErrorDialog('Unexpected error occurred');
}

// ❌ Bad error handling
try {
  final data = await apiClient.get('/endpoint');
  setState(() => _items = data);
} catch (e) {
  print('Error: $e'); // Don't print, handle properly
}
```

### Null Safety

```dart
// ✅ Use null safety
String? name;
if (name != null) {
  print(name.toUpperCase());
}

// Or use null coalescing
String displayName = name ?? 'Guest';

// Or use null-aware operators
print(name?.toUpperCase());

// ❌ Avoid late without initialization
late String name; // Will crash if not initialized before use
```

---

## Testing Strategy

### Unit Tests

```dart
// test/models/user_model_test.dart
void main() {
  group('User Model', () {
    test('creates user from JSON', () {
      final json = {'id': '1', 'name': 'John', 'email': 'john@example.com'};
      final user = User.fromJson(json);
      
      expect(user.id, equals('1'));
      expect(user.name, equals('John'));
      expect(user.email, equals('john@example.com'));
    });
  });
}
```

### Widget Tests

```dart
// test/features/auth/login_screen_test.dart
void main() {
  group('LoginScreen', () {
    testWidgets('displays login form', (WidgetTester tester) async {
      await tester.pumpWidget(const MyApp());
      
      expect(find.byType(TextField), findsWidgets);
      expect(find.byType(ElevatedButton), findsOneWidget);
    });
  });
}
```

### Run Tests

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/models/user_model_test.dart

# Generate coverage
flutter test --coverage

# Watch mode
flutter test --watch
```

---

## Performance Optimization

### Image Optimization

```dart
// ✅ Use CachedNetworkImage
CachedNetworkImage(
  imageUrl: url,
  placeholder: (context, url) => Shimmer.fromColors(...),
  errorWidget: (context, url, error) => Icon(Icons.error),
)

// ❌ Avoid repeated network requests
Image.network(url) // Downloads every time
```

### List Optimization

```dart
// ✅ Use ListView.builder
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ListTile(title: Text(items[index].name)),
)

// ❌ Avoid ListView with all items
ListView(
  children: items.map((item) => ListTile(title: Text(item.name))).toList(),
)
```

### State Management

```dart
// ✅ Use Provider selectively
Selector<CartProvider, int>(
  selector: (context, provider) => provider.items.length,
  builder: (context, itemCount, _) => Text('$itemCount items'),
)

// ❌ Avoid rebuilding entire widget
Consumer<CartProvider>(
  builder: (context, provider, _) {
    return Text('${provider.items.length} items'); // Rebuilds on any change
  },
)
```

---

## Debugging Tips

### Hot Reload vs Hot Restart

```bash
# Hot Reload (keeps state) - Press 'r'
flutter run
# Changes code but keeps app state

# Hot Restart (clears state) - Press 'R'
# Restarts app from beginning

# Full rebuild - Press 'q' then run again
# Rebuilds and relaunches
```

### Debug Prints

```dart
// ✅ Use logger package
import 'package:logger/logger.dart';

final logger = Logger();
logger.d('Debug message');
logger.e('Error message', error: e);

// ❌ Avoid print()
print('Debug'); // Don't use in production
```

### DevTools

```bash
# Start DevTools
flutter pub global activate devtools
devtools

# Or press 'd' when app is running
```

### Logcat Filtering

```bash
# Show all logs
adb logcat

# Filter by tag
adb logcat -s flutter

# Filter by app name
adb logcat | grep "brijwasi"

# Clear logs
adb logcat -c
```

### Breakpoints

1. Click left margin in VS Code to set breakpoint
2. Run app in debug mode
3. App pauses at breakpoint
4. Inspect variables in debug panel
5. Step through code with debugger controls

---

## Best Practices Summary

### Do's ✅
- Use Provider for state management
- Handle all errors explicitly
- Write meaningful comments
- Use const constructors
- Organize imports properly
- Keep functions small
- Test your code
- Use null safety
- Document public APIs
- Follow naming conventions

### Don'ts ❌
- Don't use setState in complex logic
- Don't ignore exceptions
- Don't hardcode strings
- Don't create unnecessary rebuilds
- Don't mix business logic with UI
- Don't write large functions
- Don't ignore warnings
- Don't use dynamic types
- Don't leave debug code
- Don't break naming conventions

---

## Useful Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Provider Documentation](https://pub.dev/packages/provider)
- [Flutter Performance](https://flutter.dev/docs/perf/rendering)
- [Material Design](https://material.io/design)

---

## Common Patterns

### Async/Await with Error Handling

```dart
Future<void> loadData() async {
  try {
    _isLoading = true;
    notifyListeners();
    
    final data = await fetchDataAsync();
    _data = data;
  } on TimeoutException {
    _error = 'Request timeout';
  } on DioException catch (e) {
    _error = e.message;
  } catch (e) {
    _error = 'Unknown error';
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}
```

### Pagination

```dart
class PaginatedProvider extends ChangeNotifier {
  List<Item> _items = [];
  int _currentPage = 1;
  bool _hasMore = true;
  
  Future<void> loadMore() async {
    if (!_hasMore) return;
    
    try {
      final newItems = await _repository.fetchItems(page: _currentPage);
      _items.addAll(newItems);
      _currentPage++;
      _hasMore = newItems.isNotEmpty;
      notifyListeners();
    } catch (e) {
      // Handle error
    }
  }
}
```

---

Happy coding! Follow these guidelines for a clean, maintainable codebase.
