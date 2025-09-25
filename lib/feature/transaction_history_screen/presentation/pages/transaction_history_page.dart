import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:send_money_application/feature/transaction_history_screen/presentation/cubit/history_cubit.dart';

import '../../../../core/constant/colors.dart';
import '../../../login_screen/presentation/cubit/login_cubit.dart';
import '../../../login_screen/presentation/pages/login_page.dart';

class TransactionHistoryPage extends StatefulWidget {
  const TransactionHistoryPage({super.key});

  @override
  State<TransactionHistoryPage> createState() => _TransactionHistoryPageState();
}

class _TransactionHistoryPageState extends State<TransactionHistoryPage> {
  @override
  void initState() {
    super.initState();
    context.read<HistoryCubit>().loadTransactions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainColor,
      appBar: AppBar(
        backgroundColor: AppColors.mainColor,
        title: Text("Transaction History"),
        actions: [
          IconButton(
            onPressed: () {
              context.read<LoginCubit>().logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                (route) => false,
              );
            },
            icon: Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body: BlocBuilder<HistoryCubit, HistoryState>(
        builder: (context, state) {
          if (state is HistoryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is HistoryLoaded) {
            return ListView.builder(
              itemCount: state.transactions.length,
              itemBuilder: (context, index) {
                final tx = state.transactions[index];
                return Column(
                  children: [
                    ListTile(
                      title: Text(tx.id.toString()),
                      subtitle: Text(tx.title),
                    ),
                    Divider(),
                  ],
                );
              },
            );
          } else if (state is HistoryError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text("No transactions found."));
        },
      ),
    );
  }
}
