class Order {
  final String id;
  final String userId;
  final List<CartItem> items;
  final Address deliveryAddress;
  final double subtotal;
  final double tax;
  final double deliveryCharge;
  final double? discount;
  final double total;
  final String status; // CONFIRMED, PREPARING, PACKED, ON_THE_WAY, DELIVERED, CANCELLED
  final String? paymentMethod;
  final bool isPaid;
  final DateTime createdAt;
  final DateTime? deliveredAt;
  final List<OrderStatusUpdate>? statusUpdates;

  Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.deliveryAddress,
    required this.subtotal,
    required this.tax,
    required this.deliveryCharge,
    this.discount,
    required this.total,
    required this.status,
    this.paymentMethod,
    this.isPaid = false,
    required this.createdAt,
    this.deliveredAt,
    this.statusUpdates,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      items: (json['items'] as List<dynamic>?)
              ?.map((e) => CartItem.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      deliveryAddress: Address.fromJson(json['deliveryAddress'] as Map<String, dynamic>? ?? {}),
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
      tax: (json['tax'] as num?)?.toDouble() ?? 0.0,
      deliveryCharge: (json['deliveryCharge'] as num?)?.toDouble() ?? 0.0,
      discount: (json['discount'] as num?)?.toDouble(),
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? 'CONFIRMED',
      paymentMethod: json['paymentMethod'] as String?,
      isPaid: json['isPaid'] as bool? ?? false,
      createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt'] as String) : DateTime.now(),
      deliveredAt: json['deliveredAt'] != null ? DateTime.parse(json['deliveredAt'] as String) : null,
      statusUpdates: (json['statusUpdates'] as List<dynamic>?)
          ?.map((e) => OrderStatusUpdate.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'items': items.map((e) => e.toJson()).toList(),
        'deliveryAddress': deliveryAddress.toJson(),
        'subtotal': subtotal,
        'tax': tax,
        'deliveryCharge': deliveryCharge,
        'discount': discount,
        'total': total,
        'status': status,
        'paymentMethod': paymentMethod,
        'isPaid': isPaid,
        'createdAt': createdAt.toIso8601String(),
        'deliveredAt': deliveredAt?.toIso8601String(),
        'statusUpdates': statusUpdates?.map((e) => e.toJson()).toList(),
      };

  Order copyWith({
    String? id,
    String? userId,
    List<CartItem>? items,
    Address? deliveryAddress,
    double? subtotal,
    double? tax,
    double? deliveryCharge,
    double? discount,
    double? total,
    String? status,
    String? paymentMethod,
    bool? isPaid,
    DateTime? createdAt,
    DateTime? deliveredAt,
    List<OrderStatusUpdate>? statusUpdates,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      subtotal: subtotal ?? this.subtotal,
      tax: tax ?? this.tax,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      isPaid: isPaid ?? this.isPaid,
      createdAt: createdAt ?? this.createdAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      statusUpdates: statusUpdates ?? this.statusUpdates,
    );
  }
}

class OrderStatusUpdate {
  final String status;
  final DateTime timestamp;
  final String? message;

  OrderStatusUpdate({
    required this.status,
    required this.timestamp,
    this.message,
  });

  factory OrderStatusUpdate.fromJson(Map<String, dynamic> json) {
    return OrderStatusUpdate(
      status: json['status'] as String? ?? '',
      timestamp: json['timestamp'] != null ? DateTime.parse(json['timestamp'] as String) : DateTime.now(),
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'status': status,
        'timestamp': timestamp.toIso8601String(),
        'message': message,
      };
}

// Re-export Address from user_model for convenience
import 'user_model.dart';
