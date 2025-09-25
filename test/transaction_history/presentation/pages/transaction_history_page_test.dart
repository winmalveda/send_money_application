import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:send_money_application/feature/transaction_history_screen/domain/entities/history_entities.dart';
import 'package:send_money_application/feature/transaction_history_screen/presentation/cubit/history_cubit.dart';
import 'package:send_money_application/feature/transaction_history_screen/presentation/pages/transaction_history_page.dart';

class MockHistoryCubit extends Mock implements HistoryCubit {}

void main() {
  late MockHistoryCubit mockHistoryCubit;

  setUp(() {
    mockHistoryCubit = MockHistoryCubit();

    when(() => mockHistoryCubit.loadTransactions()).thenAnswer((_) async {});

    when(() => mockHistoryCubit.state).thenReturn(HistoryInitial());
    when(() => mockHistoryCubit.stream).thenAnswer((_) => const Stream.empty());
  });

  Widget createTestWidget() {
    return MaterialApp(
      home: MultiBlocProvider(
        providers: [BlocProvider<HistoryCubit>.value(value: mockHistoryCubit)],
        child: const TransactionHistoryPage(),
      ),
    );
  }

  testWidgets('shows loading indicator when state is HistoryLoading', (
    tester,
  ) async {
    when(() => mockHistoryCubit.state).thenReturn(HistoryLoading());

    await tester.pumpWidget(createTestWidget());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows transaction list when state is HistoryLoaded', (
    tester,
  ) async {
    final transactions = [
      HistoryEntity(id: 1, title: "Test1", body: "Test"),
      HistoryEntity(id: 2, title: "Test2", body: "Test"),
    ];

    when(() => mockHistoryCubit.state).thenReturn(HistoryLoaded(transactions));

    await tester.pumpWidget(createTestWidget());

    expect(find.byType(ListTile), findsNWidgets(2));
    expect(find.text('Test1'), findsOneWidget);
    expect(find.text('Test2'), findsOneWidget);
  });

  testWidgets('shows error message when state is HistoryError', (tester) async {
    when(() => mockHistoryCubit.state).thenReturn(HistoryError('API failed'));

    await tester.pumpWidget(createTestWidget());

    expect(find.text('API failed'), findsOneWidget);
  });

  testWidgets('shows no transactions message on initial/default state', (
    tester,
  ) async {
    when(() => mockHistoryCubit.state).thenReturn(HistoryInitial());

    await tester.pumpWidget(createTestWidget());

    expect(find.text('No transactions found.'), findsOneWidget);
  });
}
