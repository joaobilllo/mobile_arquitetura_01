class Product {
  const Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
    required this.rating,
    required this.ratingCount,
    this.favorite = false,
  });

  final int id;
  final String title;
  final double price;
  final String description;
  final String image;
  final double rating;
  final int ratingCount;
  final bool favorite;

  Product copyWith({bool? favorite}) {
    return Product(
      id: id,
      title: title,
      price: price,
      description: description,
      image: image,
      rating: rating,
      ratingCount: ratingCount,
      favorite: favorite ?? this.favorite,
    );
  }
}
