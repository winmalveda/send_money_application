import '../entities/send_money_request.dart';

abstract class SendMoneyRepository {
  Future<void> sendMoney(SendMoneyRequest request);
}
