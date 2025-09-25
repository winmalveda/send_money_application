import 'package:flutter_test/flutter_test.dart';
import 'package:send_money_application/feature/dashboard_screen/presentation/cubit/wallet_cubit.dart';

void main() {
  group('WalletCubit', () {
    late WalletCubit cubit;

    setUp(() {
      cubit = WalletCubit();
    });

    test('initial state is true (visible)', () {
      expect(cubit.state, true);
    });

    test('toggleVisibility changes state', () {
      cubit.toggleVisibility();
      expect(cubit.state, false);

      cubit.toggleVisibility();
      expect(cubit.state, true);
    });
  });
}
