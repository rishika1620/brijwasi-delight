class AppConstants {
  // API Configuration
  static const String apiBaseUrl = 'http://10.0.2.2:8080/api'; // For Android emulator
  // static const String apiBaseUrl = 'http://localhost:8080/api'; // For physical device, use actual IP
  
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // API Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String refreshTokenEndpoint = '/auth/refresh';
  static const String menuEndpoint = '/menu';
  static const String ordersEndpoint = '/orders';
  static const String checkoutEndpoint = '/checkout';
  static const String notificationsEndpoint = '/notifications';
  static const String profileEndpoint = '/profile';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String cartKey = 'cart_data';
  
  // App Configuration
  static const String appName = 'Brijwasi Delight';
  static const String appVersion = '1.0.0';
  
  // Pagination
  static const int pageSize = 20;
  
  // Cache Duration
  static const Duration cacheDuration = Duration(minutes: 5);
}
