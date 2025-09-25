import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:send_money_application/feature/transaction_history_screen/domain/entities/history_entities.dart';
import 'package:send_money_application/feature/transaction_history_screen/domain/usecase/history_usecase.dart';
import 'package:send_money_application/feature/transaction_history_screen/presentation/cubit/history_cubit.dart';

class MockGetHistoryUseCase extends Mock implements GetHistoryUseCase {}

void main() {
  late MockGetHistoryUseCase mockUseCase;
  late HistoryCubit historyCubit;

  setUp(() {
    mockUseCase = MockGetHistoryUseCase();
    historyCubit = HistoryCubit(mockUseCase);
  });

  tearDown(() {
    historyCubit.close();
  });

  final mockTransactions = [HistoryEntity(id: 1, title: "Test", body: "Test")];

  blocTest<HistoryCubit, HistoryState>(
    'emits [HistoryLoading, HistoryLoaded] when use case returns data',
    build: () {
      when(() => mockUseCase()).thenAnswer((_) async => mockTransactions);
      return historyCubit;
    },
    act: (cubit) => cubit.loadTransactions(),
    expect: () => [HistoryLoading(), HistoryLoaded(mockTransactions)],
    verify: (_) {
      verify(() => mockUseCase()).called(1);
    },
  );

  blocTest<HistoryCubit, HistoryState>(
    'emits [HistoryLoading, HistoryError] when use case throws exception',
    build: () {
      when(() => mockUseCase()).thenThrow(Exception('API failed'));
      return historyCubit;
    },
    act: (cubit) => cubit.loadTransactions(),
    expect: () => [
      HistoryLoading(),
      isA<HistoryError>().having(
        (e) => e.message,
        'message',
        contains('Failed'),
      ),
    ],
    verify: (_) {
      verify(() => mockUseCase()).called(1);
    },
  );
}
