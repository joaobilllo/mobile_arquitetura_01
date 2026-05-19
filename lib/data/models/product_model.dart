import '../../domain/entities/product.dart';

class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.title,
    required super.price,
    required super.description,
    required super.thumbnail,
    required super.rating,
    required super.ratingCount,
    required super.brand,
    required super.category,
    required super.stock,
    super.favorite = false,
  });

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: (map['id'] as num).toInt(),
      title: (map['title'] as String).trim(),
      price: (map['price'] as num).toDouble(),
      description: (map['description'] as String).trim(),
      thumbnail: (map['thumbnail'] as String?)?.trim() ?? '',
      rating: (map['rating'] as num?)?.toDouble() ?? 0,
      ratingCount: 0,
      brand: (map['brand'] as String?)?.trim() ?? 'Sem marca',
      category: (map['category'] as String?)?.trim() ?? 'geral',
      stock: (map['stock'] as num?)?.toInt() ?? 0,
      favorite: false,
    );
  }

  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      id: product.id,
      title: product.title,
      price: product.price,
      description: product.description,
      thumbnail: product.thumbnail,
      rating: product.rating,
      ratingCount: product.ratingCount,
      brand: product.brand,
      category: product.category,
      stock: product.stock,
      favorite: product.favorite,
    );
  }

  Map<String, dynamic> toMap({bool includeId = true}) {
    return <String, dynamic>{
      if (includeId) 'id': id,
      'title': title,
      'price': price,
      'description': description,
      'thumbnail': thumbnail,
      'category': category,
      'brand': brand,
      'stock': stock,
    };
  }
}
