import 'dart:convert';

import 'package:http/http.dart' as http;

import '../errors/exceptions.dart';

class HttpClient {
  HttpClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const _baseUrl = 'https://fakestoreapi.com';

  Future<Map<String, dynamic>> getJson(String path) async {
    final body = await _get(path);
    final decoded = jsonDecode(body);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    throw const ServerException('Resposta inesperada do servidor');
  }

  Future<List<dynamic>> getJsonList(String path) async {
    final body = await _get(path);
    final decoded = jsonDecode(body);
    if (decoded is List<dynamic>) {
      return decoded;
    }
    throw const ServerException('Resposta inesperada do servidor');
  }

  Future<String> _get(String path) async {
    final uri = Uri.parse('$_baseUrl$path');
    final response = await _client.get(uri);

    if (response.statusCode == 200) {
      return response.body;
    }

    throw ServerException(
      'Falha ao buscar dados (status ${response.statusCode})',
    );
  }

  void close() => _client.close();
}
