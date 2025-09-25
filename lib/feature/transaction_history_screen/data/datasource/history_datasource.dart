import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:send_money_application/feature/transaction_history_screen/data/model/history_model.dart';

abstract class HistoryRemoteDataSource {
  Future<List<HistoryModel>> getTransactions();
}

class HistoryRemoteDataSourceImpl implements HistoryRemoteDataSource {
  final http.Client client;

  HistoryRemoteDataSourceImpl(this.client);

  @override
  Future<List<HistoryModel>> getTransactions() async {
    final response = await client.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: {
        'Accept': 'application/json',
        'User-Agent':
            'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/85.0.4183.121 Safari/537.36',
      },
    );
    debugPrint(response.body);
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList
          .map((jsonItem) => HistoryModel.fromJson(jsonItem))
          .toList();
    } else {
      throw Exception('Failed to load transactions');
    }
  }
}
