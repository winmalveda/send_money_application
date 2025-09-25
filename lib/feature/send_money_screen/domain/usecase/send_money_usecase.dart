import '../entities/send_money_request.dart';
import '../repositories/send_money_repositories.dart';

class SendMoneyUseCase {
  final SendMoneyRepository repository;

  SendMoneyUseCase(this.repository);

  Future<void> call(SendMoneyRequest request) {
    return repository.sendMoney(request);
  }
}
