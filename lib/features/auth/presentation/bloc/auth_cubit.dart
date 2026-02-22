import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_current_user.dart';
import '../../domain/usecases/login_with_google.dart';
import '../../domain/usecases/logout.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._loginWithGoogle, this._getCurrentUser, this._logout)
      : super(const AuthInitial());

  final LoginWithGoogleUseCase _loginWithGoogle;
  final GetCurrentUserUseCase _getCurrentUser;
  final LogoutUseCase _logout;

  Future<void> checkAuth() async {
    final result = await _getCurrentUser();
    result.fold(
      (_) => emit(const AuthNotLoggedIn()),
      (user) => emit(AuthSuccess(user)),
    );
  }

  Future<void> loginWithGoogle() async {
    emit(const AuthLoading());
    final result = await _loginWithGoogle();
    result.fold(
      (f) => emit(AuthError(f.message ?? 'Erro no login')),
      (user) => emit(AuthSuccess(user)),
    );
  }

  Future<void> logout() async {
    final result = await _logout();
    result.fold(
      (_) => emit(const AuthNotLoggedIn()),
      (_) => emit(const AuthNotLoggedIn()),
    );
  }
}
