import 'package:flutter/foundation.dart';

import '../../core/errors/exceptions.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/add_product.dart';
import '../../domain/usecases/delete_product.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/get_product_by_id.dart';
import '../../domain/usecases/update_product.dart';

class ProductController extends ChangeNotifier {
  ProductController({
    required this.getProductsUseCase,
    required this.getProductByIdUseCase,
    required this.addProductUseCase,
    required this.updateProductUseCase,
    required this.deleteProductUseCase,
  });

  final GetProducts getProductsUseCase;
  final GetProductById getProductByIdUseCase;
  final AddProduct addProductUseCase;
  final UpdateProduct updateProductUseCase;
  final DeleteProduct deleteProductUseCase;

  List<Product> products = const [];
  bool isLoading = false;
  String? errorMessage;

  int get favoriteCount => products.where((product) => product.favorite).length;

  Future<void> loadProducts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      products = await getProductsUseCase();
    } on ServerException catch (e) {
      errorMessage = e.message;
    } catch (_) {
      errorMessage = 'Erro inesperado ao carregar produtos';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<Product> fetchProductById(int productId) async {
    final fetched = await getProductByIdUseCase(productId);
    final cached = products
        .cast<Product?>()
        .firstWhere((product) => product?.id == productId, orElse: () => null);
    if (cached == null) {
      return fetched;
    }

    return fetched.copyWith(favorite: cached.favorite);
  }

  void toggleFavorite(int productId) {
    products = products
        .map((product) => product.id == productId
            ? product.copyWith(favorite: !product.favorite)
            : product)
        .toList(growable: false);
    notifyListeners();
  }

  Future<void> addProduct(Product product) async {
    errorMessage = null;
    notifyListeners();

    try {
      final createdProduct = await addProductUseCase(product);
      products = [createdProduct, ...products];
      notifyListeners();
    } on ServerException catch (e) {
      errorMessage = e.message;
      notifyListeners();
      rethrow;
    } catch (_) {
      errorMessage = 'Erro inesperado ao cadastrar produto';
      notifyListeners();
      rethrow;
    }
  }

  Future<void> updateProduct(Product product) async {
    errorMessage = null;
    notifyListeners();

    try {
      final updatedProduct = await updateProductUseCase(product);
      products = products
          .map((current) =>
              current.id == product.id ? updatedProduct : current)
          .toList(growable: false);
      notifyListeners();
    } on ServerException catch (e) {
      errorMessage = e.message;
      notifyListeners();
      rethrow;
    } catch (_) {
      errorMessage = 'Erro inesperado ao atualizar produto';
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteProduct(int productId) async {
    errorMessage = null;
    notifyListeners();

    try {
      await deleteProductUseCase(productId);
      products = products
          .where((product) => product.id != productId)
          .toList(growable: false);
      notifyListeners();
    } on ServerException catch (e) {
      errorMessage = e.message;
      notifyListeners();
      rethrow;
    } catch (_) {
      errorMessage = 'Erro inesperado ao excluir produto';
      notifyListeners();
      rethrow;
    }
  }
}
