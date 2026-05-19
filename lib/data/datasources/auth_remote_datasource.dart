import '../../core/network/http_client.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String username, required String password});
  Future<UserModel> fetchProfile(String token);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this.client);

  final HttpClient client;

  @override
  Future<UserModel> login({
    required String username,
    required String password,
  }) async {
    final payload = <String, dynamic>{
      'username': username,
      'password': password,
    };
    final result = await client.postJson('/auth/login', payload);
    return UserModel.fromMap(result);
  }

  @override
  Future<UserModel> fetchProfile(String token) async {
    final result = await client.getJson(
      '/auth/me',
      headers: _authHeaders(token),
    );
    return UserModel.fromMap(result);
  }

  Map<String, String> _authHeaders(String token) {
    return <String, String>{
      'Authorization': 'Bearer $token',
    };
  }
}
