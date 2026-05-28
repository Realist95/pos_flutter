class ProductDto {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final int stock;
  final String? imageUrl;
  final double rating;
  final bool isAvailable;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? serverId;

  const ProductDto({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.stock,
    this.imageUrl,
    required this.rating,
    required this.isAvailable,
    required this.createdAt,
    this.updatedAt,
    this.serverId,
  });

  /// Создание DTO из JSON (из API)
  factory ProductDto.fromJson(Map<String, dynamic> json) {
    return ProductDto(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      category: json['category'] ?? '',
      stock: json['stock'] ?? 0,
      imageUrl: json['imageUrl'] ?? json['image_url'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      isAvailable: json['isAvailable'] ?? json['is_available'] ?? true,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
      serverId: json['serverId'] ?? json['server_id'],
    );
  }

  /// Преобразование DTO в JSON (для отправки на API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'stock': stock,
      'imageUrl': imageUrl,
      'rating': rating,
      'isAvailable': isAvailable,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'serverId': serverId,
    };
  }

  /// Преобразование DTO в карту для локального хранилища
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'category': category,
      'stock': stock,
      'imageUrl': imageUrl,
      'rating': rating,
      'isAvailable': isAvailable,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'updatedAt': updatedAt?.millisecondsSinceEpoch,
      'serverId': serverId,
    };
  }

  /// Создание DTO из карты (из локального хранилища)
  factory ProductDto.fromMap(Map<String, dynamic> map) {
    return ProductDto(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      category: map['category'] ?? '',
      stock: map['stock'] ?? 0,
      imageUrl: map['imageUrl'],
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      isAvailable: map['isAvailable'] ?? true,
      createdAt: map['createdAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['createdAt'])
          : DateTime.now(),
      updatedAt: map['updatedAt'] != null
          ? DateTime.fromMillisecondsSinceEpoch(map['updatedAt'])
          : null,
      serverId: map['serverId'],
    );
  }

  /// Копирование DTO с изменениями
  ProductDto copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? category,
    int? stock,
    String? imageUrl,
    double? rating,
    bool? isAvailable,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? serverId,
  }) {
    return ProductDto(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      category: category ?? this.category,
      stock: stock ?? this.stock,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      isAvailable: isAvailable ?? this.isAvailable,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      serverId: serverId ?? this.serverId,
    );
  }
}
