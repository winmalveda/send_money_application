import 'package:send_money_application/feature/transaction_history_screen/domain/entities/history_entities.dart';

class HistoryModel extends HistoryEntity {
  HistoryModel({required super.id, required super.title, required super.body});

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}
