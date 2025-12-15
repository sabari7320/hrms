import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/core/error/failures.dart';
import 'package:hrms/core/storage/secure_storage_service.dart';
import '../../domain/usecase/login_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final SecureStorageService storage;

  AuthBloc(this.loginUseCase, this.storage) : super(const AuthState()) {
    on<AppStarted>(_onAppStarted);
    on<LoginRequested>(_handleLogin);
    on<LogoutRequested>(_handleLogout);
  }

  Future<void> _onAppStarted(AppStarted event, Emitter<AuthState> emit) async {
    emit(state.copyWith(isLoading: true));

    final token = await storage.getToken();

    if (token != null && token.isNotEmpty) {
      emit(
        state.copyWith(
          isLoading: false,
          isAuthenticated: true,

          // token: token
        ),
      );
    } else {
      emit(
        state.copyWith(isLoading: false, isAuthenticated: false, error: null),
      );
    }
  }

  Future<void> _handleLogin(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final user = await loginUseCase(event.email, event.password);

      await storage.saveToken(user.token);

      emit(
        state.copyWith(
          isLoading: false,
          isAuthenticated: true,
          // token: user.token,
        ),
      );
    } on Failure catch (failure) {
      emit(state.copyWith(isLoading: false, error: failure.message));
    }
  }

  Future<void> _handleLogout(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await storage.clearToken();
    emit(const AuthState());
  }
}
