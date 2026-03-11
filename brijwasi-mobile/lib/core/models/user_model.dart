class User {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String? profileImage;
  final List<Address>? addresses;
  final DateTime createdAt;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    this.profileImage,
    this.addresses,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String? ?? '',
      email: json['email'] as String? ?? '',
      name: json['name'] as String? ?? '',
      phone: json['phone'] as String?,
      profileImage: json['profileImage'] as String?,
      addresses: (json['addresses'] as List<dynamic>?)
          ?.map((e) => Address.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'name': name,
        'phone': phone,
        'profileImage': profileImage,
        'addresses': addresses?.map((e) => e.toJson()).toList(),
        'createdAt': createdAt.toIso8601String(),
      };

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? phone,
    String? profileImage,
    List<Address>? addresses,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      addresses: addresses ?? this.addresses,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class Address {
  final String? id;
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final String? landmark;
  final double? latitude;
  final double? longitude;
  final bool isDefault;
  final String addressType; // HOME, WORK, OTHER

  Address({
    this.id,
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    this.landmark,
    this.latitude,
    this.longitude,
    this.isDefault = false,
    this.addressType = 'HOME',
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'] as String?,
      street: json['street'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      zipCode: json['zipCode'] as String? ?? '',
      landmark: json['landmark'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      isDefault: json['isDefault'] as bool? ?? false,
      addressType: json['addressType'] as String? ?? 'HOME',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'street': street,
        'city': city,
        'state': state,
        'zipCode': zipCode,
        'landmark': landmark,
        'latitude': latitude,
        'longitude': longitude,
        'isDefault': isDefault,
        'addressType': addressType,
      };

  Address copyWith({
    String? id,
    String? street,
    String? city,
    String? state,
    String? zipCode,
    String? landmark,
    double? latitude,
    double? longitude,
    bool? isDefault,
    String? addressType,
  }) {
    return Address(
      id: id ?? this.id,
      street: street ?? this.street,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      landmark: landmark ?? this.landmark,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isDefault: isDefault ?? this.isDefault,
      addressType: addressType ?? this.addressType,
    );
  }
}
