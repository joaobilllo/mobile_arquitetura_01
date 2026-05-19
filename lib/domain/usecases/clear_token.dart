import '../repositories/auth_repository.dart';

class ClearToken {
  const ClearToken(this.repository);

  final AuthRepository repository;

  Future<void> call() => repository.clearToken();
}
