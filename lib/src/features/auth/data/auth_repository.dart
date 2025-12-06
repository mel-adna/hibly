import 'package:appwrite/models.dart' as models;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hibly/src/core/services/appwrite_service.dart';
import 'package:hibly/src/features/auth/domain/user_model.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final appwriteService = ref.watch(appwriteServiceProvider);
  return AuthRepository(appwriteService);
});

class AuthRepository {
  final AppwriteService _appwriteService;

  AuthRepository(this._appwriteService);

  Future<models.User?> getCurrentUser() async {
    try {
      return await _appwriteService.account.get();
    } catch (e) {
      return null;
    }
  }

  Future<void> loginWithOAuth2({required dynamic provider}) async {
    try {
      await _appwriteService.account.createOAuth2Session(provider: provider);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await _appwriteService.account.deleteSession(sessionId: 'current');
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateUserName(String name) async {
    try {
      await _appwriteService.account.updateName(name: name);
    } catch (e) {
      rethrow;
    }
  }

  // Helper to get user data from database if you store extra fields there
  // For now, we'll just return the Auth user wrapped in UserModel
  Future<UserModel?> getUserData(String userId) async {
    // TODO: Fetch from database if needed
    // For now, we rely on account.get()
    return null;
  }
}
