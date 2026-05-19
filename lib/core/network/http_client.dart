import 'dart:convert';

import 'package:http/http.dart' as http;

import '../errors/exceptions.dart';

class HttpClient {
  HttpClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const _baseUrl = 'https://dummyjson.com';

  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, String>? headers,
  }) async {
    final body = await _get(path, headers: headers);
    final decoded = jsonDecode(body);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    throw const ServerException('Resposta inesperada do servidor');
  }

  Future<List<dynamic>> getJsonList(
    String path, {
    Map<String, String>? headers,
  }) async {
    final body = await _get(path, headers: headers);
    final decoded = jsonDecode(body);
    if (decoded is List<dynamic>) {
      return decoded;
    }
    throw const ServerException('Resposta inesperada do servidor');
  }

  Future<Map<String, dynamic>> postJson(
    String path,
    Map<String, dynamic> body,
  ) async {
    final responseBody = await _send(
      method: 'POST',
      path: path,
      body: body,
    );
    final decoded = jsonDecode(responseBody);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    throw const ServerException('Resposta inesperada do servidor');
  }

  Future<Map<String, dynamic>> putJson(
    String path,
    Map<String, dynamic> body,
  ) async {
    final responseBody = await _send(
      method: 'PUT',
      path: path,
      body: body,
    );
    final decoded = jsonDecode(responseBody);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    throw const ServerException('Resposta inesperada do servidor');
  }

  Future<void> delete(String path) async {
    await _send(method: 'DELETE', path: path);
  }

  Future<String> _get(
    String path, {
    Map<String, String>? headers,
  }) async {
    final uri = Uri.parse('$_baseUrl$path');
    final response = await _client.get(uri, headers: headers);

    if (response.statusCode == 200) {
      return response.body;
    }

    final errorMessage = _extractErrorMessage(response.body);
    throw ServerException(
      errorMessage ?? 'Falha ao buscar dados (status ${response.statusCode})',
    );
  }

  Future<String> _send({
    required String method,
    required String path,
    Map<String, dynamic>? body,
  }) async {
    final uri = Uri.parse('$_baseUrl$path');
    late final http.Response response;

    if (method == 'POST') {
      response = await _client.post(
        uri,
        headers: const {'Content-Type': 'application/json'},
        body: jsonEncode(body ?? const <String, dynamic>{}),
      );
    } else if (method == 'PUT') {
      response = await _client.put(
        uri,
        headers: const {'Content-Type': 'application/json'},
        body: jsonEncode(body ?? const <String, dynamic>{}),
      );
    } else if (method == 'DELETE') {
      response = await _client.delete(uri);
    } else {
      throw const ServerException('Metodo HTTP nao suportado');
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body.isEmpty ? '{}' : response.body;
    }

    final errorMessage = _extractErrorMessage(response.body);
    throw ServerException(
      errorMessage ??
          'Falha na requisicao $method (status ${response.statusCode})',
    );
  }

  String? _extractErrorMessage(String body) {
    if (body.isEmpty) {
      return null;
    }

    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic> && decoded['message'] is String) {
        return decoded['message'] as String;
      }
    } catch (_) {
      return null;
    }

    return null;
  }

  void close() => _client.close();
}
