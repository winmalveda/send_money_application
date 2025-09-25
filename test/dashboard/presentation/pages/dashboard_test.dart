import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';

import 'package:send_money_application/feature/dashboard_screen/presentation/pages/dashboard.dart';
import 'package:send_money_application/feature/dashboard_screen/presentation/cubit/wallet_cubit.dart';
import 'package:send_money_application/feature/send_money_screen/presentation/cubit/send_money_cubit.dart';

class MockSendMoneyCubit extends Mock implements SendMoneyCubit {}

class MockWalletCubit extends Mock implements WalletCubit {}

void main() {
  late MockWalletCubit mockWalletCubit;

  setUp(() {
    mockWalletCubit = MockWalletCubit();
    when(() => mockWalletCubit.state).thenReturn(false);
    when(() => mockWalletCubit.stream).thenAnswer((_) => Stream.value(false));
  });

  Widget createTestWidget() {
    return MaterialApp(
      home: MultiBlocProvider(
        providers: [BlocProvider<WalletCubit>.value(value: mockWalletCubit)],
        child: Dashboard(),
      ),
    );
  }

  testWidgets('renders Dashboard with masked balance and toggles visibility', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    expect(find.text('Dashboard Screen'), findsOneWidget);

    expect(find.text('₱ 500.00'), findsOneWidget);

    when(() => mockWalletCubit.state).thenReturn(true);
    when(() => mockWalletCubit.stream).thenAnswer((_) => Stream.value(true));

    await tester.tap(find.byIcon(Icons.visibility_off));
    await tester.pumpAndSettle();

    expect(find.text('******'), findsOneWidget);
  });
}
