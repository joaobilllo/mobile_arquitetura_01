import '../entities/product.dart';
import '../repositories/product_repository.dart';

class UpdateProduct {
  const UpdateProduct(this.repository);

  final ProductRepository repository;

  Future<Product> call(Product product) => repository.updateProduct(product);
}
