import 'package:flutter/material.dart';
import '../models/menu_model.dart';
import '../models/cart_model.dart';
import '../services/storage_service.dart';
import '../constants/app_constants.dart';
import 'package:uuid/uuid.dart';

class CartProvider extends ChangeNotifier {
  final StorageService _storageService;

  List<CartItem> _items = [];
  bool _isLoading = false;
  String? _error;

  CartProvider({required StorageService storageService}) : _storageService = storageService;

  // Getters
  List<CartItem> get items => _items;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  double get totalPrice => _items.fold(0.0, (sum, item) => sum + item.totalPrice);

  Future<void> init() async {
    // Load cart from storage if needed
    notifyListeners();
  }

  void addItem({
    required MenuItem menuItem,
    required int quantity,
    List<SelectedCustomization> selectedCustomizations = const [],
    String? notes,
  }) {
    final cartItemId = const Uuid().v4();

    // Check if item with same customizations already exists
    final existingIndex = _items.indexWhere((item) {
      return item.menuItemId == menuItem.id &&
          item.selectedCustomizations.length == selectedCustomizations.length &&
          item.selectedCustomizations.every((custom) => selectedCustomizations.contains(custom));
    });

    if (existingIndex != -1) {
      // Increase quantity
      _items[existingIndex] = _items[existingIndex].copyWith(
        quantity: _items[existingIndex].quantity + quantity,
      );
    } else {
      // Add new item
      final newItem = CartItem(
        id: cartItemId,
        menuItemId: menuItem.id,
        name: menuItem.name,
        price: menuItem.price,
        quantity: quantity,
        selectedCustomizations: selectedCustomizations,
        notes: notes,
      );
      _items.add(newItem);
    }

    notifyListeners();
  }

  void updateQuantity(String cartItemId, int newQuantity) {
    final index = _items.indexWhere((item) => item.id == cartItemId);
    if (index != -1) {
      if (newQuantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index] = _items[index].copyWith(quantity: newQuantity);
      }
      notifyListeners();
    }
  }

  void removeItem(String cartItemId) {
    _items.removeWhere((item) => item.id == cartItemId);
    notifyListeners();
  }

  void updateNotes(String cartItemId, String notes) {
    final index = _items.indexWhere((item) => item.id == cartItemId);
    if (index != -1) {
      _items[index] = _items[index].copyWith(notes: notes);
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool get isEmpty => _items.isEmpty;

  int getItemQuantity(String menuItemId) {
    final items = _items.where((item) => item.menuItemId == menuItemId);
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
