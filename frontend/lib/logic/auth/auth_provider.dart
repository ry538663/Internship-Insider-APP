import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';
import '../internships/internship_provider.dart'; // provides dioClientProvider

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return AuthRepository(dioClient);
});

// For holding authentication state (logged in user)
class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  final AuthRepository _repository;

  AuthNotifier(this._repository) : super(const AsyncValue.data(null)) {
    // Attempt to load token from secure storage and fetch profile on startup
    _initializeUser();
  }

  Future<void> _initializeUser() async {
    state = const AsyncValue.loading();
    try {
      // NOTE: In a real app, retrieve the token from secure storage here first
      // final user = await _repository.getUserProfile();
      // state = AsyncValue.data(user);
      state = const AsyncValue.data(null); // Default to not loggeed in
    } catch (e) {
      state = const AsyncValue.data(null);
    }
  }

  Future<bool> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final tokens = await _repository.login(email, password);
      // NOTE: Save tokens to Secure Storage here!
      // await SecureStorage.saveToken(tokens['access']);

      // Fetch full profile info after login
      final user = await _repository.getUserProfile();
      state = AsyncValue.data(user);
      return true;
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
      return false;
    }
  }

  void logout() {
    // Clear secure storage
    state = const AsyncValue.data(null);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});
