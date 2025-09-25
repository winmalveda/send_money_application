import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:send_money_application/core/constant/colors.dart';
import 'package:send_money_application/feature/dashboard_screen/presentation/cubit/wallet_cubit.dart';
import 'package:send_money_application/feature/login_screen/presentation/cubit/login_cubit.dart';
import 'package:send_money_application/feature/login_screen/presentation/pages/login_page.dart';
import 'package:send_money_application/feature/send_money_screen/domain/usecase/send_money_usecase.dart';
import 'package:send_money_application/feature/send_money_screen/presentation/cubit/send_money_cubit.dart';
import 'package:send_money_application/feature/transaction_history_screen/data/datasource/history_datasource.dart';
import 'package:send_money_application/feature/transaction_history_screen/data/repositories/history_repository_impl.dart';
import 'package:send_money_application/feature/transaction_history_screen/domain/usecase/history_usecase.dart';
import 'package:send_money_application/feature/transaction_history_screen/presentation/cubit/history_cubit.dart';

import 'feature/send_money_screen/data/datasource/send_money_datasource.dart';
import 'feature/send_money_screen/data/repositories/send_money_repositories.dart';

void main() {
  final httpClient = http.Client();

  final sendMoneyremoteDataSource = SendMoneyRemoteDataSourceImpl(httpClient);
  final sendMoneyRepository = SendMoneyRepositoryImpl(
    sendMoneyremoteDataSource,
  );
  final sendMoneyUseCase = SendMoneyUseCase(sendMoneyRepository);

  final historyremoteDataSource = HistoryRemoteDataSourceImpl(httpClient);
  final historyRepository = HistoryRepositoryImpl(historyremoteDataSource);
  final historyUseCase = GetHistoryUseCase(historyRepository);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LoginCubit()),
        BlocProvider(create: (context) => WalletCubit()),
        BlocProvider(create: (context) => SendMoneyCubit(sendMoneyUseCase)),
        BlocProvider(create: (context) => HistoryCubit(historyUseCase)),
      ],
      child: MaterialApp(
        theme: ThemeData(primaryColor: AppColors.mainColor),
        home: LoginPage(),
      ),
    ),
  );
}
