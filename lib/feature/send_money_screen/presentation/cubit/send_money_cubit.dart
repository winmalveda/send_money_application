import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/send_money_request.dart';
import '../../domain/usecase/send_money_usecase.dart';
import 'send_money_state.dart';

class SendMoneyCubit extends Cubit<SendMoneyState> {
  final SendMoneyUseCase sendMoneyUseCase;

  SendMoneyCubit(this.sendMoneyUseCase) : super(SendMoneyInitial());

  Future<void> send(double amount) async {
    emit(SendMoneyLoading());
    try {
      final request = SendMoneyRequest(amount: amount);
      await sendMoneyUseCase(request);
      emit(SendMoneySuccess());
    } catch (e) {
      emit(SendMoneyError("Failed to send money"));
    }
  }

  void reset() => emit(SendMoneyInitial());
}
