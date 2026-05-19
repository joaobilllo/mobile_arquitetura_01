import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class LoginUser {
  const LoginUser(this.repository);

  final AuthRepository repository;

  Future<User> call({required String username, required String password}) {
    return repository.login(username: username, password: password);
  }
}
