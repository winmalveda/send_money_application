import 'package:send_money_application/feature/transaction_history_screen/domain/entities/history_entities.dart';
import 'package:send_money_application/feature/transaction_history_screen/domain/repositories/history_repositories.dart';

class GetHistoryUseCase {
  final HistoryRepositories repository;

  GetHistoryUseCase(this.repository);

  Future<List<HistoryEntity>> call() {
    return repository.getTransactions();
  }
}
