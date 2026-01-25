import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hrms/core/session/session_manager.dart';
import 'package:hrms/core/storage/secure_storage_service.dart';
import 'package:hrms/feature/auth/domain/usecase/login_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final SecureStorageService storage;
  final AuthSessionManager sessionManager;

  late final StreamSubscription<AuthSessionEvent> _sessionSub;

  AuthBloc(this.loginUseCase, this.storage, this.sessionManager)
    : super(const AuthState(status: AuthStatus.unauthenticated)) {
    on<AppStarted>(_onAppStarted);
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);

    // 🔥 LISTEN ONLY FOR LOGOUT
    _sessionSub = sessionManager.stream.listen((event) {
      if (event == AuthSessionEvent.loggedOut) {
        add(LogoutRequested());
      }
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
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final response = await loginUseCase(
        event.email,
        event.password,
        event.propertyCode,
      );
      await storage.saveToken(response.email);
      await storage.saveToken(response.token);

      // 🔥 DO NOT trigger logout
      sessionManager.loggedIn();

      emit(state.copyWith(status: AuthStatus.authenticated, isLoading: false));
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          isLoading: false,
          error: e.toString(),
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
    _sessionSub.cancel();
    return super.close();
  }
}
