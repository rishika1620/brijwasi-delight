class CartItem {
  final String id;
  final String menuItemId;
  final String name;
  final double price;
  final int quantity;
  final List<SelectedCustomization> selectedCustomizations;
  final String? notes;

  CartItem({
    required this.id,
    required this.menuItemId,
    required this.name,
    required this.price,
    required this.quantity,
    this.selectedCustomizations = const [],
    this.notes,
  });

  double get totalPrice {
    double customizationPrice = selectedCustomizations.fold(0.0, (sum, custom) => sum + custom.price);
    return (price + customizationPrice) * quantity;
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] as String? ?? '',
      menuItemId: json['menuItemId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      quantity: json['quantity'] as int? ?? 1,
      selectedCustomizations: (json['selectedCustomizations'] as List<dynamic>?)
              ?.map((e) => SelectedCustomization.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'menuItemId': menuItemId,
        'name': name,
        'price': price,
        'quantity': quantity,
        'selectedCustomizations': selectedCustomizations.map((e) => e.toJson()).toList(),
        'notes': notes,
      };

  CartItem copyWith({
    String? id,
    String? menuItemId,
    String? name,
    double? price,
    int? quantity,
    List<SelectedCustomization>? selectedCustomizations,
    String? notes,
  }) {
    return CartItem(
      id: id ?? this.id,
      menuItemId: menuItemId ?? this.menuItemId,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      selectedCustomizations: selectedCustomizations ?? this.selectedCustomizations,
      notes: notes ?? this.notes,
    );
  }
}

class SelectedCustomization {
  final String customizationId;
  final String customizationName;
  final String optionId;
  final String optionName;
  final double price;

  SelectedCustomization({
    required this.customizationId,
    required this.customizationName,
    required this.optionId,
    required this.optionName,
    required this.price,
  });

  factory SelectedCustomization.fromJson(Map<String, dynamic> json) {
    return SelectedCustomization(
      customizationId: json['customizationId'] as String? ?? '',
      customizationName: json['customizationName'] as String? ?? '',
      optionId: json['optionId'] as String? ?? '',
      optionName: json['optionName'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
        'customizationId': customizationId,
        'customizationName': customizationName,
        'optionId': optionId,
        'optionName': optionName,
        'price': price,
      };
}
