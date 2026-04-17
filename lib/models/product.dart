class Product {
  const Product({
    this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.category,
  });

  final String? id;
  final String name;
  final double price;
  final String description;
  final String imageUrl;
  final String category;

  Product copyWith({
    String? id,
    String? name,
    double? price,
    String? description,
    String? imageUrl,
    String? category,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
    );
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString(),
      name: (json['name'] ?? json['title'] ?? '').toString().trim(),
      price: _parsePrice(json['price']),
      description: (json['description'] ?? '').toString().trim(),
      imageUrl: (json['imageUrl'] ?? json['image'] ?? '').toString().trim(),
      category: (json['category'] ?? '').toString().trim(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      if (id != null) 'id': id,
      'title': name,
      'price': price,
      'description': description,
      'image': imageUrl,
      'category': category,
    };
  }

  static double _parsePrice(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}