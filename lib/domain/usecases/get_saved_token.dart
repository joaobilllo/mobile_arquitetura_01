import '../repositories/auth_repository.dart';

class GetSavedToken {
  const GetSavedToken(this.repository);

  final AuthRepository repository;

  Future<String?> call() => repository.getSavedToken();
}
