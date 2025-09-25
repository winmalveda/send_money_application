import 'package:flutter_test/flutter_test.dart';
import 'package:send_money_application/feature/login_screen/presentation/cubit/login_cubit.dart';

void main() {
  group('LoginCubit', () {
    late LoginCubit loginCubit;

    setUp(() {
      loginCubit = LoginCubit();
    });

    test('initial state is AuthInitial', () {
      expect(loginCubit.state, isA<LoginInitial>());
    });

    test('login success', () {
      loginCubit.login('maya', 'maya');
      expect(loginCubit.state, isA<LoginSuccess>());
    });

    test('login failure', () {
      loginCubit.login('wrong', 'creds');
      expect(loginCubit.state, isA<LoginFailed>());
    });

    test('logout returns to initial', () {
      loginCubit.logout();
      expect(loginCubit.state, isA<LoginInitial>());
    });
  });
}
