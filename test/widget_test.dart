// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_arquitetura_01/domain/usecases/add_product.dart';
import 'package:mobile_arquitetura_01/domain/usecases/delete_product.dart';
import 'package:mobile_arquitetura_01/domain/usecases/get_products.dart';
import 'package:mobile_arquitetura_01/main.dart';
import 'package:mobile_arquitetura_01/domain/entities/product.dart';
import 'package:mobile_arquitetura_01/domain/repositories/product_repository.dart';
import 'package:mobile_arquitetura_01/domain/usecases/update_product.dart';

void main() {
  testWidgets('renderiza a tela inicial', (WidgetTester tester) async {
    final repository = _FakeProductRepository();
    await tester.pumpWidget(
      MyApp(
        getProductsUseCase: GetProducts(repository),
        addProductUseCase: AddProduct(repository),
        updateProductUseCase: UpdateProduct(repository),
        deleteProductUseCase: DeleteProduct(repository),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Loja FakeStore'), findsOneWidget);
  });
}

class _FakeProductRepository implements ProductRepository {
  final List<Product> _products = const [];

  @override
  Future<Product> addProduct(Product product) async => product;

  @override
  Future<void> deleteProduct(int id) async {}

  @override
  Future<List<Product>> fetchProducts() async => _products;

  @override
  Future<Product> updateProduct(Product product) async => product;
}
