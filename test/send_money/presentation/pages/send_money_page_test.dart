import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:send_money_application/core/widgets/text_form_field_widget.dart';
import 'package:send_money_application/feature/dashboard_screen/presentation/pages/dashboard.dart';
import 'package:send_money_application/feature/login_screen/presentation/cubit/login_cubit.dart';
import 'package:send_money_application/feature/send_money_screen/presentation/cubit/send_money_cubit.dart';
import 'package:send_money_application/feature/send_money_screen/presentation/cubit/send_money_state.dart';
import 'package:send_money_application/feature/send_money_screen/presentation/pages/send_money_page.dart';

class MockSendMoneyCubit extends Mock implements SendMoneyCubit {}

class MockLoginCubit extends Mock implements LoginCubit {}

void main() {
  late MockSendMoneyCubit mockSendMoneyCubit;
  late MockLoginCubit mockLoginCubit;

  setUp(() {
    mockSendMoneyCubit = MockSendMoneyCubit();
    mockLoginCubit = MockLoginCubit();

    when(() => mockSendMoneyCubit.state).thenReturn(SendMoneyInitial());
    when(
      () => mockSendMoneyCubit.stream,
    ).thenAnswer((_) => const Stream.empty());

    when(() => mockLoginCubit.logout()).thenReturn(null);
  });

  Widget createTestWidget() {
    return MaterialApp(
      home: MultiBlocProvider(
        providers: [
          BlocProvider<SendMoneyCubit>.value(value: mockSendMoneyCubit),
          BlocProvider<LoginCubit>.value(value: mockLoginCubit),
        ],
        child: SendMoneyPage(),
      ),
    );
  }

  testWidgets('renders SendMoneyPage and form elements', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    expect(find.text('Send Money'), findsOneWidget);
    expect(find.byType(TextFormFieldWidget), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);
  });

  testWidgets('shows validation errors when submitting empty form', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Amount is required'), findsOneWidget);
  });

  testWidgets('shows validation error on invalid amount', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormFieldWidget), '0.5');
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid amount'), findsOneWidget);
  });

  testWidgets('calls send on valid amount submission', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    when(
      () => mockSendMoneyCubit.send(any()),
    ).thenAnswer((_) async => Future.value());

    await tester.enterText(find.byType(TextFormFieldWidget), '100');
    await tester.tap(find.text('Submit'));
    await tester.pump();

    verify(() => mockSendMoneyCubit.send(100)).called(1);
  });

  testWidgets('shows success modal and navigates to Dashboard', (
    WidgetTester tester,
  ) async {
    whenListen(
      mockSendMoneyCubit,
      Stream.fromIterable([SendMoneySuccess()]),
      initialState: SendMoneyInitial(),
    );

    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    // Modal should appear with success message
    expect(find.text('Send Money was successful!'), findsOneWidget);

    // Tap "Back to Home"
    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();

    expect(find.byType(Dashboard), findsOneWidget);
  });

  testWidgets('shows error modal on SendMoneyError state', (
    WidgetTester tester,
  ) async {
    const errorMessage = 'Failed to send money';

    whenListen(
      mockSendMoneyCubit,
      Stream.fromIterable([SendMoneyError(errorMessage)]),
      initialState: SendMoneyInitial(),
    );

    await tester.pumpWidget(createTestWidget());
    await tester.pumpAndSettle();

    expect(find.text(errorMessage), findsOneWidget);
  });
}
