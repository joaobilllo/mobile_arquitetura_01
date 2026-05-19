import '../entities/product.dart';
import '../repositories/product_repository.dart';

class GetProductById {
  const GetProductById(this.repository);

  final ProductRepository repository;

  Future<Product> call(int id) => repository.fetchProductById(id);
}
