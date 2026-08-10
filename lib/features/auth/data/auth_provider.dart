import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthState {
  final AuthStatus status;
  final String? errorMessage;
  final String? userEmail;
  final String? userName;

  const AuthState({
    this.status = AuthStatus.initial,
    this.errorMessage,
    this.userEmail,
    this.userName,
  });

  AuthState copyWith({
    AuthStatus? status,
    String? errorMessage,
    String? userEmail,
    String? userName,
  }) {
    return AuthState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      userEmail: userEmail ?? this.userEmail,
      userName: userName ?? this.userName,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState(status: AuthStatus.unauthenticated));

  Future<void> signIn(String email, String password) async {
    state = state.copyWith(status: AuthStatus.loading);
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    if (email.contains('@') && password.length >= 6) {
      state = AuthState(
        status: AuthStatus.authenticated,
        userEmail: email,
        userName: email.split('@').first,
      );
    } else {
      state = state.copyWith(
        status: AuthStatus.error,
        errorMessage: 'Invalid email or password.',
      );
    }
  }

  Future<void> register(
      String email, String password, String name, String phone) async {
    state = state.copyWith(status: AuthStatus.loading);
    await Future.delayed(const Duration(seconds: 1));

    state = AuthState(
      status: AuthStatus.authenticated,
      userEmail: email,
      userName: name,
    );
  }

  Future<void> signOut() async {
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
