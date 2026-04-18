import '../entities/product.dart';
import '../repositories/product_repository.dart';

class AddProduct {
  const AddProduct(this.repository);

  final ProductRepository repository;

  Future<Product> call(Product product) => repository.addProduct(product);
}
