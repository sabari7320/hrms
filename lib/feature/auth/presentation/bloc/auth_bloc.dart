import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/core/error/failures.dart';
import 'package:hrms/core/session/session_manager.dart';
import 'package:hrms/core/storage/secure_storage_service.dart';
import 'package:hrms/feature/auth/domain/usecase/login_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final SecureStorageService storage;
  final AuthSessionManager sessionManager;

  late final StreamSubscription _logoutSub;

  AuthBloc(this.loginUseCase, this.storage, this.sessionManager)
    : super(const AuthState()) {
    on<AppStarted>(_onAppStarted);
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);

    // 🔥 forced logout from interceptor
    _logoutSub = sessionManager.stream.listen((_) {
      add(LogoutRequested());
    });
  }

  Future<void> _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    final token = await storage.getToken();

    emit(
      state.copyWith(
        status: (token != null && token.isNotEmpty)
            ? AuthStatus.authenticated
            : AuthStatus.unauthenticated,
      ),
    );
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearError: true));

    try {
      print('Login successful from bloc area');
      final user = await loginUseCase(
        event.email,
        event.password,
        event.propertyCode,
      );

      await storage.saveToken(user.token);
      print('Login successful, token saved: ${user.token}');
      emit(state.copyWith(status: AuthStatus.authenticated, isLoading: false));
    } on Failure catch (e) {
      print("ERROR DURING LOGIN: $e");

      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          isLoading: false,
          error: e.message,
        ),
      );
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await storage.clear();

    emit(const AuthState(status: AuthStatus.unauthenticated));
  }

  @override
  Future<void> close() {
    _logoutSub.cancel();
    return super.close();
  }
}
