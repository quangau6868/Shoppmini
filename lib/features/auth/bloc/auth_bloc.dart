import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:shopmini/features/auth/bloc/auth_event.dart';
import 'package:shopmini/features/auth/bloc/auth_state.dart';
import 'package:shopmini/features/auth/data/model/user_model.dart';
import 'package:shopmini/features/auth/data/repositories/auth_repository.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<LoginEvent>(_login);
    on<RegisterEvent>(_register);
  }

  Future<void> _login(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final success = await repository.login(
        event.username,
        event.password,
      );

      if (success) {
        emit(AuthSuccess('Login thành công'));
      } else {
        emit(AuthError('Sai tài khoản hoặc mật khẩu'));
      }
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _register(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await repository.register(
        UserModel(
          username: event.username,
          password: event.password,
        ),
      );
      emit(AuthSuccess('Đăng ký thành công'));
    } catch (e) {
      emit(AuthError('Đăng ký thất bại'));
    }
  }
}
