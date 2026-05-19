import 'package:flutter/foundation.dart';

import '../../core/errors/exceptions.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/clear_token.dart';
import '../../domain/usecases/get_profile.dart';
import '../../domain/usecases/get_saved_token.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/save_token.dart';

class SessionController extends ChangeNotifier {
  SessionController({
    required this.loginUserUseCase,
    required this.getProfileUseCase,
    required this.getSavedTokenUseCase,
    required this.saveTokenUseCase,
    required this.clearTokenUseCase,
  });

  final LoginUser loginUserUseCase;
  final GetProfile getProfileUseCase;
  final GetSavedToken getSavedTokenUseCase;
  final SaveToken saveTokenUseCase;
  final ClearToken clearTokenUseCase;

  User? user;
  bool isLoading = false;
  bool isRestoring = false;
  String? errorMessage;

  bool get isAuthenticated => user != null;

  Future<void> restoreSession() async {
    isRestoring = true;
    errorMessage = null;
    notifyListeners();

    try {
      final token = await getSavedTokenUseCase();
      if (token == null || token.isEmpty) {
        return;
      }
      user = await getProfileUseCase(token);
      user = User(
        id: user!.id,
        username: user!.username,
        firstName: user!.firstName,
        lastName: user!.lastName,
        image: user!.image,
        token: token,
      );
    } on ServerException catch (e) {
      errorMessage = e.message;
      await clearTokenUseCase();
      user = null;
    } catch (_) {
      errorMessage = 'Erro inesperado ao restaurar sessao';
      await clearTokenUseCase();
      user = null;
    } finally {
      isRestoring = false;
      notifyListeners();
    }
  }

  Future<bool> login({required String username, required String password}) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      user = await loginUserUseCase(username: username, password: password);
      if (user != null && user!.token.isNotEmpty) {
        await saveTokenUseCase(user!.token);
      }
      return true;
    } on ServerException catch (e) {
      errorMessage = _mapAuthError(e.message);
      return false;
    } catch (_) {
      errorMessage = 'Erro inesperado ao autenticar';
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void logout() {
    user = null;
    clearTokenUseCase();
    notifyListeners();
  }

  Future<void> refreshProfile() async {
    final token = user?.token ?? await getSavedTokenUseCase();
    if (token == null || token.isEmpty) {
      return;
    }

    try {
      final updated = await getProfileUseCase(token);
      user = User(
        id: updated.id,
        username: updated.username,
        firstName: updated.firstName,
        lastName: updated.lastName,
        image: updated.image,
        token: token,
      );
      notifyListeners();
    } catch (_) {
      // ignore error, UI can keep existing data
    }
  }

  String _mapAuthError(String message) {
    final normalized = message.toLowerCase();
    if (normalized.contains('invalid')) {
      return 'Credenciais invalidas';
    }
    return message;
  }
}
