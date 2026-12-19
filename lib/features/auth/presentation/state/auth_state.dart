import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bildora/core/providers/providers.dart';
import 'package:bildora/core/services/dio_client.dart';
import 'package:bildora/features/auth/domain/models/auth_user.dart';
import 'package:bildora/features/auth/data/repositories/auth_repository.dart';
import 'package:bildora/core/services/secure_storage_service.dart';

// Auth state
class AuthState {
  final AuthUser? user;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.error,
  });

  bool get isAuthenticated => user != null && !user!.isTokenExpired;

  AuthState copyWith({
    AuthUser? user,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

// Auth state notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _authRepository;
  final SecureStorageService _storageService;
  final DioClient _dioClient;

  AuthNotifier(
    this._authRepository,
    this._storageService,
    this._dioClient,
  ) : super(const AuthState()) {
    _init();
  }

  Future<void> _init() async {
    final user = await _storageService.getAuthUser();
    if (user != null && !user.isTokenExpired) {
      _dioClient.setAuthToken(user.token);
      state = state.copyWith(user: user);
    }
  }

  Future<bool> signIn({
    required String username,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    final (user, failure) = await _authRepository.signIn(
      username: username,
      password: password,
    );

    if (failure != null) {
      state = state.copyWith(
        isLoading: false,
        error: failure.message,
      );
      return false;
    }

    if (user != null) {
      await _storageService.saveAuthUser(user);
      _dioClient.setAuthToken(user.token);
      state = state.copyWith(
        user: user,
        isLoading: false,
        error: null,
      );
      return true;
    }

    state = state.copyWith(
      isLoading: false,
      error: 'خطای غیرمنتظره',
    );
    return false;
  }

  Future<void> signOut() async {
    await _storageService.clearAuthUser();
    _dioClient.clearAuthToken();
    state = const AuthState();
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Auth provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    ref.watch(authRepositoryProvider),
    ref.watch(secureStorageServiceProvider),
    ref.watch(dioClientProvider),
  );
});
