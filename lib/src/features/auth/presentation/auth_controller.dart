import 'dart:async';
import 'package:appwrite/models.dart' as models;
import 'package:appwrite/enums.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hibly/src/features/auth/data/auth_repository.dart';

final authControllerProvider =
    AsyncNotifierProvider<AuthController, models.User?>(() {
      return AuthController();
    });

class AuthController extends AsyncNotifier<models.User?> {
  @override
  Future<models.User?> build() async {
    final authRepository = ref.watch(authRepositoryProvider);
    return _checkUserSession(authRepository);
  }

  Future<models.User?> _checkUserSession(AuthRepository authRepository) async {
    try {
      return await authRepository.getCurrentUser();
    } catch (e) {
      return null;
    }
  }

  Future<void> loginWithGoogle() async {
    final authRepository = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await authRepository.loginWithOAuth2(provider: OAuthProvider.google);
      return _checkUserSession(authRepository);
    });
  }

  Future<void> loginWithApple() async {
    final authRepository = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await authRepository.loginWithOAuth2(provider: OAuthProvider.apple);
      return _checkUserSession(authRepository);
    });
  }

  Future<void> completeProfile(String username) async {
    final authRepository = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await authRepository.updateUserName(username);
      return _checkUserSession(authRepository);
    });
  }

  Future<void> logout() async {
    final authRepository = ref.read(authRepositoryProvider);
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await authRepository.logout();
      return null;
    });
  }
}
