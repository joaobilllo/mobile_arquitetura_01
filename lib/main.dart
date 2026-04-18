import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/network/http_client.dart';
import 'data/datasources/product_remote_datasource.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/usecases/add_product.dart';
import 'domain/usecases/delete_product.dart';
import 'domain/usecases/get_products.dart';
import 'domain/usecases/update_product.dart';
import 'presentation/controllers/product_controller.dart';
import 'presentation/pages/home_page.dart';

void main() {
  final httpClient = HttpClient();
  final dataSource = ProductRemoteDataSourceImpl(httpClient);
  final repository = ProductRepositoryImpl(dataSource);

  runApp(
    MyApp(
      getProductsUseCase: GetProducts(repository),
      addProductUseCase: AddProduct(repository),
      updateProductUseCase: UpdateProduct(repository),
      deleteProductUseCase: DeleteProduct(repository),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.getProductsUseCase,
    required this.addProductUseCase,
    required this.updateProductUseCase,
    required this.deleteProductUseCase,
  });

  final GetProducts getProductsUseCase;
  final AddProduct addProductUseCase;
  final UpdateProduct updateProductUseCase;
  final DeleteProduct deleteProductUseCase;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductController(
        getProductsUseCase: getProductsUseCase,
        addProductUseCase: addProductUseCase,
        updateProductUseCase: updateProductUseCase,
        deleteProductUseCase: deleteProductUseCase,
      ),
      child: MaterialApp(
        title: 'FakeStore Produtos',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        home: const HomePage(),
      ),
    );
  }
}
