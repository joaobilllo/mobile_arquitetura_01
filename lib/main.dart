import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/network/http_client.dart';
import 'data/datasources/auth_local_datasource.dart';
import 'data/datasources/auth_remote_datasource.dart';
import 'data/datasources/product_remote_datasource.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/product_repository_impl.dart';
import 'domain/usecases/add_product.dart';
import 'domain/usecases/clear_token.dart';
import 'domain/usecases/delete_product.dart';
import 'domain/usecases/get_product_by_id.dart';
import 'domain/usecases/get_products.dart';
import 'domain/usecases/get_profile.dart';
import 'domain/usecases/get_saved_token.dart';
import 'domain/usecases/login_user.dart';
import 'domain/usecases/save_token.dart';
import 'domain/usecases/update_product.dart';
import 'presentation/controllers/product_controller.dart';
import 'presentation/controllers/session_controller.dart';
import 'presentation/pages/auth_gate.dart';

void main() {
  final httpClient = HttpClient();
  final dataSource = ProductRemoteDataSourceImpl(httpClient);
  final repository = ProductRepositoryImpl(dataSource);
  final authDataSource = AuthRemoteDataSourceImpl(httpClient);
  final authLocalDataSource = AuthLocalDataSourceImpl();
  final authRepository = AuthRepositoryImpl(authDataSource, authLocalDataSource);

  runApp(
    MyApp(
      getProductsUseCase: GetProducts(repository),
      getProductByIdUseCase: GetProductById(repository),
      addProductUseCase: AddProduct(repository),
      updateProductUseCase: UpdateProduct(repository),
      deleteProductUseCase: DeleteProduct(repository),
      loginUserUseCase: LoginUser(authRepository),
      getProfileUseCase: GetProfile(authRepository),
      getSavedTokenUseCase: GetSavedToken(authRepository),
      saveTokenUseCase: SaveToken(authRepository),
      clearTokenUseCase: ClearToken(authRepository),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.getProductsUseCase,
    required this.getProductByIdUseCase,
    required this.addProductUseCase,
    required this.updateProductUseCase,
    required this.deleteProductUseCase,
    required this.loginUserUseCase,
    required this.getProfileUseCase,
    required this.getSavedTokenUseCase,
    required this.saveTokenUseCase,
    required this.clearTokenUseCase,
  });

  final GetProducts getProductsUseCase;
  final GetProductById getProductByIdUseCase;
  final AddProduct addProductUseCase;
  final UpdateProduct updateProductUseCase;
  final DeleteProduct deleteProductUseCase;
  final LoginUser loginUserUseCase;
  final GetProfile getProfileUseCase;
  final GetSavedToken getSavedTokenUseCase;
  final SaveToken saveTokenUseCase;
  final ClearToken clearTokenUseCase;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductController(
        getProductsUseCase: getProductsUseCase,
        getProductByIdUseCase: getProductByIdUseCase,
        addProductUseCase: addProductUseCase,
        updateProductUseCase: updateProductUseCase,
        deleteProductUseCase: deleteProductUseCase,
      ),
      child: ChangeNotifierProvider(
        create: (_) => SessionController(
          loginUserUseCase: loginUserUseCase,
          getProfileUseCase: getProfileUseCase,
          getSavedTokenUseCase: getSavedTokenUseCase,
          saveTokenUseCase: saveTokenUseCase,
          clearTokenUseCase: clearTokenUseCase,
        ),
        child: MaterialApp(
          title: 'DummyJSON Produtos',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
            useMaterial3: true,
          ),
          home: const AuthGate(),
        ),
      ),
    );
  }
}
