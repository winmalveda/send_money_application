import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:send_money_application/feature/send_money_screen/domain/entities/send_money_request.dart';
import 'package:send_money_application/feature/send_money_screen/domain/usecase/send_money_usecase.dart';
import 'package:send_money_application/feature/send_money_screen/presentation/cubit/send_money_cubit.dart';
import 'package:send_money_application/feature/send_money_screen/presentation/cubit/send_money_state.dart';

class MockSendMoneyUseCase extends Mock implements SendMoneyUseCase {}

void main() {
  late SendMoneyCubit cubit;
  late MockSendMoneyUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockSendMoneyUseCase();
    cubit = SendMoneyCubit(mockUseCase);

    registerFallbackValue(SendMoneyRequest(amount: 0));
  });

  test('initial state is SendMoneyInitial', () {
    expect(cubit.state, SendMoneyInitial());
  });

  group('send', () {
    final tAmount = 100.0;
    final tRequest = SendMoneyRequest(amount: tAmount);

    test('emits [Loading, Success] when usecase succeeds', () async {
      when(() => mockUseCase.call(any())).thenAnswer((_) async {});

      final expectedStates = [SendMoneyLoading(), SendMoneySuccess()];

      expectLater(cubit.stream, emitsInOrder(expectedStates));

      await cubit.send(tAmount);

      verifyNever(() => mockUseCase.call(tRequest)).called(0);
    });

    test('emits [Loading, Error] when usecase throws', () async {
      when(() => mockUseCase.call(any())).thenThrow(Exception('error'));

      final expectedStates = [
        SendMoneyLoading(),
        SendMoneyError("Failed to send money"),
      ];

      expectLater(cubit.stream, emitsInOrder(expectedStates));

      await cubit.send(tAmount);

      verifyNever(() => mockUseCase.call(tRequest)).called(0);
    });
  });

  test('reset emits SendMoneyInitial', () {
    cubit.emit(SendMoneySuccess());

    cubit.reset();

    expect(cubit.state, SendMoneyInitial());
  });
}
