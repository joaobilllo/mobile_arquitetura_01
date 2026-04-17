import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductService {
  ProductService({http.Client? client}) : _client = client ?? http.Client();

  static const String _baseUrl = 'https://fakestoreapi.com';
  final http.Client _client;

  Future<List<Product>> fetchProducts() async {
    final response = await _client.get(Uri.parse('$_baseUrl/products'));
    _throwIfFailed(response);

    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw Exception('Resposta invalida ao carregar produtos.');
    }

    return decoded
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList(growable: false);
  }

  Future<Product> addProduct(Product product) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl/products'),
      headers: _jsonHeaders,
      body: jsonEncode(product.toJson()),
    );
    _throwIfFailed(response);

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw Exception('Resposta invalida ao cadastrar produto.');
    }
    return Product.fromJson(decoded);
  }

  Future<Product> updateProduct(Product product) async {
    final id = product.id;
    if (id == null || id.isEmpty) {
      throw Exception('Produto sem id para atualizacao.');
    }

    final response = await _client.put(
      Uri.parse('$_baseUrl/products/$id'),
      headers: _jsonHeaders,
      body: jsonEncode(product.toJson()),
    );
    _throwIfFailed(response);

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw Exception('Resposta invalida ao atualizar produto.');
    }
    return Product.fromJson(decoded);
  }

  Future<void> deleteProduct(String id) async {
    final response = await _client.delete(Uri.parse('$_baseUrl/products/$id'));
    _throwIfFailed(response);
  }

  static const Map<String, String> _jsonHeaders = {
    'Content-Type': 'application/json',
  };

  void _throwIfFailed(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
        'Erro de servidor (status ${response.statusCode}).',
      );
    }
  }
}