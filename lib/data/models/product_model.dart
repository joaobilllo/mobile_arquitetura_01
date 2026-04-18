import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.title,
    required super.price,
    required super.description,
    required super.image,
    required super.rating,
    required super.ratingCount,
    super.favorite = false,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    final rating = map['rating'] as Map<String, dynamic>?;
    return ProductModel(
      id: (map['id'] as num).toInt(),
      title: (map['title'] as String).trim(),
      price: (map['price'] as num).toDouble(),
      description: (map['description'] as String).trim(),
      image: map['image'] as String,
      rating: (rating?['rate'] as num?)?.toDouble() ?? 0,
      ratingCount: (rating?['count'] as num?)?.toInt() ?? 0,
      favorite: false,
    );
  }

  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      id: product.id,
      title: product.title,
      price: product.price,
      description: product.description,
      image: product.image,
      rating: product.rating,
      ratingCount: product.ratingCount,
      favorite: product.favorite,
    );
  }

  Map<String, dynamic> toMap({bool includeId = true}) {
    return <String, dynamic>{
      if (includeId) 'id': id,
      'title': title,
      'price': price,
      'description': description,
      'image': image,
      'category': 'general',
    };
  }
}
