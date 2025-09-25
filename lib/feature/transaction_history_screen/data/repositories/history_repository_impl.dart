import 'package:send_money_application/feature/transaction_history_screen/data/datasource/history_datasource.dart';
import 'package:send_money_application/feature/transaction_history_screen/domain/entities/history_entities.dart';
import 'package:send_money_application/feature/transaction_history_screen/domain/repositories/history_repositories.dart';

class HistoryRepositoryImpl implements HistoryRepositories {
  final HistoryRemoteDataSource remoteDataSource;

  HistoryRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<HistoryEntity>> getTransactions() {
    return remoteDataSource.getTransactions();
  }
}
