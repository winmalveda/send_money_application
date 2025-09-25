import '../../domain/entities/send_money_request.dart';

class SendMoneyModel {
  final double amount;

  SendMoneyModel({required this.amount});

  Map<String, dynamic> toJson() => {'amount': amount};

  factory SendMoneyModel.fromEntity(SendMoneyRequest entity) {
    return SendMoneyModel(amount: entity.amount);
  }
}
