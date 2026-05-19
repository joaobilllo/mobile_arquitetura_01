import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this.remoteDataSource, this.localDataSource);

  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  @override
  Future<User> login({required String username, required String password}) {
    return remoteDataSource.login(username: username, password: password);
  }

  @override
  Future<User> fetchProfile(String token) {
    return remoteDataSource.fetchProfile(token);
  }

  @override
  Future<void> saveToken(String token) {
    return localDataSource.saveToken(token);
  }

  @override
  Future<String?> getSavedToken() {
    return localDataSource.getToken();
  }

  @override
  Future<void> clearToken() {
    return localDataSource.clearToken();
  }
}
