import '../../domain/entities/send_money_request.dart';
import '../../domain/repositories/send_money_repositories.dart';
import '../datasource/send_money_datasource.dart';
import '../model/send_money_model.dart';

class SendMoneyRepositoryImpl implements SendMoneyRepository {
  final SendMoneyRemoteDataSource remoteDataSource;

  SendMoneyRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> sendMoney(SendMoneyRequest request) async {
    final model = SendMoneyModel.fromEntity(request);
    await remoteDataSource.sendMoney(model);
  }
}
