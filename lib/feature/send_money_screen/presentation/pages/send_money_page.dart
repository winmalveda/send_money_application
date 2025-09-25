import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:send_money_application/feature/dashboard_screen/presentation/pages/dashboard.dart';

import '../../../../core/constant/colors.dart';
import '../../../../core/constant/style.dart';
import '../../../../core/widgets/text_button_widget.dart';
import '../../../../core/widgets/text_form_field_widget.dart';
import '../../../login_screen/presentation/cubit/login_cubit.dart';
import '../../../login_screen/presentation/pages/login_page.dart';
import '../cubit/send_money_cubit.dart';
import '../cubit/send_money_state.dart';

class SendMoneyPage extends StatelessWidget {
  final _txnFormKey = GlobalKey<FormState>();
  final amountController = TextEditingController();

  SendMoneyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainColor,
      appBar: AppBar(
        backgroundColor: AppColors.mainColor,
        title: Text("Send Money"),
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
      body: BlocConsumer<SendMoneyCubit, SendMoneyState>(
        listener: (context, state) {
          if (state is SendMoneySuccess) {
            showModalBottomSheet(
              backgroundColor: AppColors.secondaryColor,
              context: context,
              isDismissible: false,
              builder: (_) => SizedBox(
                height: 320,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Center(
                        child: Text(
                          "Send Money was successful!",
                          textAlign: TextAlign.center,
                          style: AppStyle.titleTextStyle,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.all(16),
                      child: TextButtonWidget(
                        color: AppColors.buttonColor,
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => Dashboard()),
                          );
                        },
                        child: Text("Back to Home"),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else if (state is SendMoneyError) {
            showModalBottomSheet(
              backgroundColor: AppColors.secondaryColor,
              context: context,
              builder: (_) => SizedBox(
                height: 150,
                child: Center(
                  child: Text(
                    state.message,
                    textAlign: TextAlign.center,
                    style: AppStyle.titleTextStyle,
                  ),
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _txnFormKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: TextFormFieldWidget(
                      labelText: 'Amount',
                      controller: amountController,
                      focusNode: FocusNode(),
                      textInputType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Amount is required';
                        } else if (double.parse(value) < 1) {
                          return 'Invalid amount';
                        }
                        return null;
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Center(
                      child: state is SendMoneyLoading
                          ? CircularProgressIndicator()
                          : TextButtonWidget(
                              color: AppColors.buttonColor,
                              onPressed: () async {
                                if (_txnFormKey.currentState!.validate()) {
                                  FocusScope.of(context).unfocus();
                                  final amount = double.parse(
                                    amountController.text,
                                  );
                                  context.read<SendMoneyCubit>().send(amount);
                                }
                              },
                              child: Text(
                                'Submit',
                                style: AppStyle.labelTextStyle,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
