import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';
import '../services/api_client.dart';
import '../constants/app_constants.dart';
import 'package:dio/dio.dart';

class AuthProvider extends ChangeNotifier {
  final ApiClient _apiClient;
  final StorageService _storageService;

  User? _user;
  String? _token;
  bool _isLoading = false;
  String? _error;
  bool _isAuthenticated = false;

  AuthProvider({
    required ApiClient apiClient,
    required StorageService storageService,
  })  : _apiClient = apiClient,
        _storageService = storageService;

  // Getters
  User? get user => _user;
  String? get token => _token;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _isAuthenticated;

  Future<void> init() async {
    _token = _storageService.getToken();
    _user = _storageService.getUser();
    if (_token != null) {
      _apiClient.setAuthToken(_token!);
      _isAuthenticated = true;
    }
    notifyListeners();
  }

  Future<bool> login({required String email, required String password}) async {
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
        _token = data['token'] as String?;
        _user = User.fromJson(data['user'] as Map<String, dynamic>? ?? {});

        if (_token != null) {
          await _storageService.saveToken(_token!);
          await _storageService.saveUser(_user!);
          _apiClient.setAuthToken(_token!);
          _isAuthenticated = true;
          notifyListeners();
          return true;
        }
      }
      return false;
    } on DioException catch (e) {
      _error = e.response?.data['message'] ?? 'Login failed';
      notifyListeners();
      return false;
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required String name,
    String? phone,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiClient.post(
        AppConstants.registerEndpoint,
        data: {
          'email': email,
          'password': password,
          'name': name,
          'phone': phone,
        },
      );

      if (response.statusCode == 201) {
        final data = response.data;
        _token = data['token'] as String?;
        _user = User.fromJson(data['user'] as Map<String, dynamic>? ?? {});

        if (_token != null) {
          await _storageService.saveToken(_token!);
          await _storageService.saveUser(_user!);
          _apiClient.setAuthToken(_token!);
          _isAuthenticated = true;
          notifyListeners();
          return true;
        }
      }
      return false;
    } on DioException catch (e) {
      _error = e.response?.data['message'] ?? 'Registration failed';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _storageService.logout();
      _apiClient.removeAuthToken();
      _user = null;
      _token = null;
      _isAuthenticated = false;
    } catch (e) {
      _error = 'Logout failed';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile({required User updatedUser}) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiClient.put(
        '${AppConstants.profileEndpoint}/${updatedUser.id}',
        data: updatedUser.toJson(),
      );

      if (response.statusCode == 200) {
        _user = User.fromJson(response.data as Map<String, dynamic>);
        await _storageService.saveUser(_user!);
        notifyListeners();
        return true;
      }
      return false;
    } on DioException catch (e) {
      _error = e.response?.data['message'] ?? 'Update failed';
      notifyListeners();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
