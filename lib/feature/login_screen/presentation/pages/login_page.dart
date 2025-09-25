import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:send_money_application/core/constant/colors.dart';
import 'package:send_money_application/feature/login_screen/presentation/cubit/login_cubit.dart';

import '../../../../core/constant/style.dart';
import '../../../../core/widgets/text_button_widget.dart';
import '../../../../core/widgets/text_form_field_widget.dart';
import '../../../dashboard_screen/presentation/pages/dashboard.dart';

class LoginPage extends StatelessWidget {
  final _loginFormKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => Dashboard()),
          );
        } else if (state is LoginFailed) {
          context.read<LoginCubit>().resetState();
          Fluttertoast.showToast(
            msg: state.message,
            toastLength: Toast.LENGTH_LONG,
            gravity: ToastGravity.TOP,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0,
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.mainColor,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _loginFormKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Login Screen", style: AppStyle.titleTextStyle),
                SizedBox(height: 60),
                TextFormFieldWidget(
                  labelText: 'Username',
                  controller: usernameController,
                  focusNode: usernameFocusNode,
                  textInputType: TextInputType.text,
                  onComplete: () {
                    passwordFocusNode.requestFocus();
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Username is required';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 12),
                TextFormFieldWidget(
                  labelText: 'Password',
                  controller: passwordController,
                  focusNode: passwordFocusNode,
                  obscureText: true,
                  textInputType: TextInputType.text,
                  onComplete: () {
                    context.read<LoginCubit>().login(
                      usernameController.text,
                      passwordController.text,
                    );
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Password is required';
                    }
                    return null;
                  },
                ),

                SizedBox(height: 36),
                Center(
                  child: TextButtonWidget(
                    color: AppColors.buttonColor,
                    onPressed: () {
                      if (_loginFormKey.currentState!.validate()) {
                        context.read<LoginCubit>().login(
                          usernameController.text,
                          passwordController.text,
                        );
                      }
                    },
                    child: Text('Login', style: AppStyle.labelTextStyle),
                  ),
                ),
                SizedBox(height: 120),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
