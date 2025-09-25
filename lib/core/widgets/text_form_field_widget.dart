import 'package:flutter/material.dart';
import 'package:send_money_application/core/constant/style.dart';

class TextFormFieldWidget extends StatelessWidget {
  const TextFormFieldWidget({
    super.key,
    required this.labelText,
    required this.focusNode,
    required this.controller,
    required this.validator,
    this.maxLength,
    this.onComplete,
    this.obscureText,
    this.textInputType,
  });

  final String labelText;
  final TextEditingController controller;
  final FocusNode focusNode;
  final int? maxLength;
  final String? Function(String?) validator;
  final TextInputType? textInputType;
  final Function()? onComplete;
  final bool? obscureText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(labelText, style: AppStyle.labelTextStyle),
        const SizedBox(height: 5),
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          decoration: const InputDecoration(
            counterText: "",
            border: OutlineInputBorder(),
          ),
          maxLength: maxLength ?? 99,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          obscureText: obscureText ?? false,
          keyboardType: textInputType ?? TextInputType.text,
          onEditingComplete: onComplete ?? () {},
          validator: validator,
        ),
      ],
    );
  }
}
