import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login({required String username, required String password});
  Future<User> fetchProfile(String token);
  Future<void> saveToken(String token);
  Future<String?> getSavedToken();
  Future<void> clearToken();
}
