import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:send_money_application/core/widgets/text_button_widget.dart';
import 'package:send_money_application/core/widgets/text_form_field_widget.dart';
import 'package:send_money_application/feature/login_screen/presentation/cubit/login_cubit.dart';
import 'package:send_money_application/feature/login_screen/presentation/pages/login_page.dart';

class MockLoginCubit extends Mock implements LoginCubit {}

class MockLoginState extends Fake implements LoginState {}

void main() {
  late MockLoginCubit mockLoginCubit;

  setUpAll(() {
    registerFallbackValue(MockLoginState());
  });

  setUp(() {
    mockLoginCubit = MockLoginCubit();
  });

  Widget makeTestableWidget(Widget child) {
    return MaterialApp(
      home: BlocProvider<LoginCubit>.value(value: mockLoginCubit, child: child),
    );
  }

  testWidgets('renders LoginPage with form elements', (
    WidgetTester tester,
  ) async {
    final mockLoginCubit = MockLoginCubit();

    when(() => mockLoginCubit.state).thenReturn(LoginInitial());

    when(
      () => mockLoginCubit.stream,
    ).thenAnswer((_) => const Stream<LoginState>.empty());

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<LoginCubit>.value(
          value: mockLoginCubit,
          child: LoginPage(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Login Screen'), findsOneWidget);
    expect(find.byType(TextFormFieldWidget), findsNWidgets(2));
    expect(find.byType(TextButtonWidget), findsNWidgets(1));
  });

  testWidgets('shows validation errors if fields are empty', (
    WidgetTester tester,
  ) async {
    final mockLoginCubit = MockLoginCubit();

    when(() => mockLoginCubit.state).thenReturn(LoginInitial());

    when(
      () => mockLoginCubit.stream,
    ).thenAnswer((_) => const Stream<LoginState>.empty());

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<LoginCubit>.value(
          value: mockLoginCubit,
          child: LoginPage(),
        ),
      ),
    );

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Username is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('calls login when fields are valid', (WidgetTester tester) async {
    final mockLoginCubit = MockLoginCubit();

    when(() => mockLoginCubit.state).thenReturn(LoginInitial());
    when(
      () => mockLoginCubit.stream,
    ).thenAnswer((_) => const Stream<LoginState>.empty());

    await tester.pumpWidget(
      makeTestableWidget(
        MaterialApp(
          home: BlocProvider<LoginCubit>.value(
            value: mockLoginCubit,
            child: LoginPage(),
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextFormFieldWidget).at(0), 'maya');
    await tester.enterText(find.byType(TextFormFieldWidget).at(1), 'maya');

    await tester.tap(find.text('Login'));
    await tester.pump();

    verify(() => mockLoginCubit.login('maya', 'maya')).called(1);
  });

  testWidgets('navigates to Dashboard on LoginSuccess', (
    WidgetTester tester,
  ) async {
    whenListen(
      mockLoginCubit,
      Stream.fromIterable([LoginInitial(), LoginSuccess()]),
      initialState: LoginInitial(),
    );

    await tester.pumpWidget(makeTestableWidget(LoginPage()));
    await tester.pumpAndSettle();

    expect(find.text('Login Screen'), findsNothing);
  });

  testWidgets('shows toast on LoginFailed', (WidgetTester tester) async {
    when(() => mockLoginCubit.state).thenReturn(LoginInitial());

    whenListen(
      mockLoginCubit,
      Stream.fromIterable([LoginInitial(), LoginFailed('Invalid credentials')]),
      initialState: LoginInitial(),
    );

    await tester.pumpWidget(makeTestableWidget(LoginPage()));

    await tester.pump(const Duration(seconds: 1));
  });
}
