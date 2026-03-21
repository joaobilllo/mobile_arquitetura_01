import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/network/http_client.dart';
import 'data/datasources/product_remote_datasource.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/usecases/get_products.dart';
import 'presentation/controllers/product_controller.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/pages/product_list_page.dart';

void main() {
  final httpClient = HttpClient();
  final dataSource = ProductRemoteDataSourceImpl(httpClient);
  final repository = ProductRepositoryImpl(dataSource);
  final getProducts = GetProducts(repository);

  runApp(MyApp(getProductsUseCase: getProducts));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.getProductsUseCase});

  final GetProducts getProductsUseCase;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductController(getProductsUseCase),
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
