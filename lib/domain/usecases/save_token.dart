import '../repositories/auth_repository.dart';

class SaveToken {
  const SaveToken(this.repository);

  final AuthRepository repository;

  Future<void> call(String token) => repository.saveToken(token);
}
