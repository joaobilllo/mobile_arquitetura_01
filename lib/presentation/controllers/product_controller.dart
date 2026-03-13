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
}
