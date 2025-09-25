import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:send_money_application/feature/transaction_history_screen/domain/usecase/history_usecase.dart';

import '../../domain/entities/history_entities.dart';

part 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  final GetHistoryUseCase useCase;

  HistoryCubit(this.useCase) : super(HistoryInitial());

  Future<void> loadTransactions() async {
    emit(HistoryLoading());
    try {
      final transactions = await useCase();
      emit(HistoryLoaded(transactions));
    } catch (e) {
      emit(HistoryError("Failed to fetch transactions"));
    }
  }
}
