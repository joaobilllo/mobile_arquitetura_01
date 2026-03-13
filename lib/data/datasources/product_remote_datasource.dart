import '../../core/network/http_client.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl(this.client);

  final HttpClient client;

  @override
  Future<List<ProductModel>> fetchProducts() async {
    final result = await client.getJsonList('/products');
    return result
        .whereType<Map<String, dynamic>>()
        .map(ProductModel.fromMap)
        .toList(growable: false);
  }
}
