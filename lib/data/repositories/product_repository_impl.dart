import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_datasource.dart';

class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(this.remoteDataSource);

  final ProductRemoteDataSource remoteDataSource;

  @override
  Future<List<Product>> fetchProducts() => remoteDataSource.fetchProducts();

  @override
  Future<Product> fetchProductById(int id) {
    return remoteDataSource.fetchProductById(id);
  }

  @override
  Future<Product> addProduct(Product product) {
    return remoteDataSource.addProduct(product);
  }

  @override
  Future<Product> updateProduct(Product product) {
    return remoteDataSource.updateProduct(product);
  }

  @override
  Future<void> deleteProduct(int id) {
    return remoteDataSource.deleteProduct(id);
  }
}
