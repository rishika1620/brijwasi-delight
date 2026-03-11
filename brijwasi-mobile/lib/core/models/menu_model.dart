class MenuItem {
  final String id;
  final String name;
  final String? description;
  final double price;
  final String? imageUrl;
  final String category;
  final double? rating;
  final int? reviews;
  final bool isVegetarian;
  final bool isSpicy;
  final List<String>? tags;
  final List<Customization>? customizations;

  MenuItem({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    this.imageUrl,
    required this.category,
    this.rating,
    this.reviews,
    this.isVegetarian = false,
    this.isSpicy = false,
    this.tags,
    this.customizations,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) {
    return MenuItem(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['imageUrl'] as String?,
      category: json['category'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble(),
      reviews: json['reviews'] as int?,
      isVegetarian: json['isVegetarian'] as bool? ?? false,
      isSpicy: json['isSpicy'] as bool? ?? false,
      tags: (json['tags'] as List<dynamic>?)?.cast<String>(),
      customizations: (json['customizations'] as List<dynamic>?)
          ?.map((e) => Customization.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'price': price,
        'imageUrl': imageUrl,
        'category': category,
        'rating': rating,
        'reviews': reviews,
        'isVegetarian': isVegetarian,
        'isSpicy': isSpicy,
        'tags': tags,
        'customizations': customizations?.map((e) => e.toJson()).toList(),
      };

  MenuItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    String? category,
    double? rating,
    int? reviews,
    bool? isVegetarian,
    bool? isSpicy,
    List<String>? tags,
    List<Customization>? customizations,
  }) {
    return MenuItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      isVegetarian: isVegetarian ?? this.isVegetarian,
      isSpicy: isSpicy ?? this.isSpicy,
      tags: tags ?? this.tags,
      customizations: customizations ?? this.customizations,
    );
  }
}

class Customization {
  final String id;
  final String name;
  final List<CustomizationOption> options;

  Customization({
    required this.id,
    required this.name,
    required this.options,
  });

  factory Customization.fromJson(Map<String, dynamic> json) {
    return Customization(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      options: (json['options'] as List<dynamic>?)
              ?.map((e) => CustomizationOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'options': options.map((e) => e.toJson()).toList(),
      };
}

class CustomizationOption {
  final String id;
  final String name;
  final double price;

  CustomizationOption({
    required this.id,
    required this.name,
    required this.price,
  });

  factory CustomizationOption.fromJson(Map<String, dynamic> json) {
    return CustomizationOption(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
      };
}
