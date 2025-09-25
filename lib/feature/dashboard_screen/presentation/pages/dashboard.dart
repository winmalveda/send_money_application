import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:send_money_application/core/constant/colors.dart';
import 'package:send_money_application/core/constant/style.dart';
import 'package:send_money_application/core/widgets/text_button_widget.dart';
import 'package:send_money_application/feature/dashboard_screen/presentation/widget/wallet_widget.dart';
import 'package:send_money_application/feature/login_screen/presentation/cubit/login_cubit.dart';
import 'package:send_money_application/feature/login_screen/presentation/pages/login_page.dart';
import 'package:send_money_application/feature/send_money_screen/presentation/pages/send_money_page.dart';
import 'package:send_money_application/feature/transaction_history_screen/presentation/pages/transaction_history_page.dart';

import '../cubit/wallet_cubit.dart';

class Dashboard extends StatelessWidget {
  final double balance = 500.00;

  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => WalletCubit(),
      child: Scaffold(
        backgroundColor: AppColors.mainColor,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: AppColors.mainColor,
          title: Text("Dashboard Screen", style: AppStyle.titleTextStyle),
        ),
        body: Center(
          child: Column(
            children: [
              SizedBox(height: 20),
              BlocBuilder<WalletCubit, bool>(
                builder: (context, isVisible) {
                  return WalletWidget(
                    heigth: 190,
                    amount: isVisible
                        ? '₱ ${balance.toStringAsFixed(2)}'
                        : '******',
                    icons: Icon(
                      isVisible ? Icons.visibility_off : Icons.visibility,
                    ),
                    onTap: () => context.read<WalletCubit>().toggleVisibility(),
                  );
                },
              ),
              SizedBox(height: 36),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextButtonWidget(
                        height: 120,
                        color: AppColors.buttonColor,
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => SendMoneyPage()),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Icon(
                              Icons.send,
                              color: AppColors.secondaryColor,
                              size: 50,
                            ),
                            Text("Send Money", style: AppStyle.buttonTextStyle),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 24),
                    Expanded(
                      child: TextButtonWidget(
                        height: 120,
                        color: AppColors.buttonColor,
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TransactionHistoryPage(),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Icon(
                              Icons.history,
                              color: AppColors.secondaryColor,
                              size: 50,
                            ),
                            Text(
                              "Transaction History",
                              style: AppStyle.buttonTextStyle,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: TextButtonWidget(
                  color: AppColors.buttonColor,
                  onPressed: () {
                    context.read<LoginCubit>().logout();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => LoginPage()),
                    );
                  },
                  child: Text("Logout", style: AppStyle.buttonTextStyle),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
