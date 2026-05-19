import '../../core/network/http_client.dart';
import '../../domain/entities/product.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchProducts();
  Future<ProductModel> fetchProductById(int id);
  Future<ProductModel> addProduct(Product product);
  Future<ProductModel> updateProduct(Product product);
  Future<void> deleteProduct(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl(this.client);

  final HttpClient client;

  @override
  Future<List<ProductModel>> fetchProducts() async {
    final result = await client.getJson('/products');
    final products = result['products'];
    if (products is List<dynamic>) {
      return products
          .whereType<Map<String, dynamic>>()
          .map(ProductModel.fromMap)
          .toList(growable: false);
    }

    return const [];
  }

  @override
  Future<ProductModel> fetchProductById(int id) async {
    final result = await client.getJson('/products/$id');
    return ProductModel.fromMap(result);
  }

  @override
  Future<ProductModel> addProduct(Product product) async {
    final payload = ProductModel.fromEntity(product).toMap(includeId: false);
    final result = await client.postJson('/products', payload);
    return ProductModel.fromMap(result);
  }

  @override
  Future<ProductModel> updateProduct(Product product) async {
    final payload = ProductModel.fromEntity(product).toMap();
    final result = await client.putJson('/products/${product.id}', payload);
    return ProductModel.fromMap(result);
  }

  @override
  Future<void> deleteProduct(int id) {
    return client.delete('/products/$id');
  }
}
