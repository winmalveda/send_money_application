import 'package:send_money_application/feature/transaction_history_screen/domain/entities/history_entities.dart';

abstract class HistoryRepositories {
  Future<List<HistoryEntity>> getTransactions();
}
