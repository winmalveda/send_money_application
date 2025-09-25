import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  void login(String username, String password) {
    if (username == 'maya' && password == 'maya') {
      emit(LoginSuccess());
    } else {
      emit(LoginFailed("Invalid credentials"));
    }
  }

  void resetState() {
    emit(LoginInitial());
  }

  void logout() {
    emit(LoginInitial());
  }
}
