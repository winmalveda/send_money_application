import 'package:flutter/material.dart';
import 'package:send_money_application/core/constant/colors.dart';
import 'package:send_money_application/core/constant/style.dart';

class WalletWidget extends StatelessWidget {
  final double heigth;
  final Icon icons;
  final String amount;
  final Function() onTap;
  const WalletWidget({
    super.key,
    required this.heigth,
    required this.amount,
    required this.icons,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        elevation: 10,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.secondaryColor,
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),
          height: 170,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.wallet, color: AppColors.buttonColor),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text("E-Wallet", style: AppStyle.labelTextStyle),
                  ),
                ],
              ),
              const Divider(),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("PHP", style: AppStyle.labelTextStyle),
                        GestureDetector(onTap: onTap, child: icons),
                      ],
                    ),
                    Text(
                      key: Key('wallet_amount'),
                      amount,
                      style: AppStyle.titleTextStyle,
                    ),
                  ],
                ),
              ),
              const Divider(),
            ],
          ),
        ),
      ),
    );
  }
}
