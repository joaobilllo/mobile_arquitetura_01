import 'package:flutter/foundation.dart';

import '../../core/errors/exceptions.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products.dart';

class ProductController extends ChangeNotifier {
  ProductController(this.getProductsUseCase);

  final GetProducts getProductsUseCase;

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

  void toggleFavorite(int productId) {
    products = products
        .map((product) => product.id == productId
            ? product.copyWith(favorite: !product.favorite)
            : product)
        .toList(growable: false);
    notifyListeners();
  }
}
