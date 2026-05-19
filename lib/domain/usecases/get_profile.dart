import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class GetProfile {
  const GetProfile(this.repository);

  final AuthRepository repository;

  Future<User> call(String token) => repository.fetchProfile(token);
}
