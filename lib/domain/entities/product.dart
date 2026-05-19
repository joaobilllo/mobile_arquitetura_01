class Product {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.thumbnail,
    required this.rating,
    required this.ratingCount,
    required this.brand,
    required this.category,
    required this.stock,
    this.favorite = false,
  });

  final int id;
  final String title;
  final double price;
  final String description;
  final String thumbnail;
  final double rating;
  final int ratingCount;
  final String brand;
  final String category;
  final int stock;
  final bool favorite;

  Product copyWith({bool? favorite}) {
    return Product(
      id: id,
      title: title,
      price: price,
      description: description,
      thumbnail: thumbnail,
      rating: rating,
      ratingCount: ratingCount,
      brand: brand,
      category: category,
      stock: stock,
      favorite: favorite ?? this.favorite,
    );
  }
}
