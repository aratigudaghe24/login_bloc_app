import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    // 1. Check if fields are empty
    if (event.email.isEmpty || event.password.isEmpty) {
      emit(LoginError('Email and Password cannot be empty'));
      return;
    }

    // 2. Check email
    if (!event.email.contains('@')) {
      emit(LoginError('Please enter a valid email'));
      return;
    }

    // 3. Check password length
    if (event.password.length < 6) {
      emit(LoginError('Password must be at least 6 characters'));
      return;
    }

    // 4. Show loading
    emit(LoginLoading());

    // Simulate login process
    await Future.delayed(const Duration(seconds: 2));

    // 5. Login successful
    emit(LoginSuccess());
  }
}
