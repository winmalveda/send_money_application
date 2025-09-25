import 'package:flutter/material.dart';
import 'package:send_money_application/core/constant/style.dart';

class TextButtonWidget extends StatelessWidget {
  final Function() onPressed;
  final Widget child;
  final double? height;
  final Color? color;

  const TextButtonWidget({
    super.key,
    required this.onPressed,
    required this.child,
    this.height,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: height ?? 60,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: color ?? Colors.transparent,
          side: const BorderSide(width: 1, color: Colors.black),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          textStyle: AppStyle.buttonTextStyle,
        ),
        onPressed: onPressed,
        child: child,
      ),
    );
  }
}
