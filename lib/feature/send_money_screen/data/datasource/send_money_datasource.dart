import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../model/send_money_model.dart';

abstract class SendMoneyRemoteDataSource {
  Future<void> sendMoney(SendMoneyModel model);
}

class SendMoneyRemoteDataSourceImpl implements SendMoneyRemoteDataSource {
  final http.Client client;

  SendMoneyRemoteDataSourceImpl(this.client);

  @override
  Future<void> sendMoney(SendMoneyModel model) async {
    final response = await client.post(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(model.toJson()),
    );
    debugPrint(response.body);
    if (response.statusCode != 201) {
      throw Exception("Failed to send money");
    }
  }
}
