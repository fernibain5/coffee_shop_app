import 'package:flutter/material.dart';
import 'package:coffee_shop_app/src/constants/app_colors.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    this.isLoading = false,
    this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.isSizedFullWidth = false,
    this.textSize,
    this.height = Sizes.p48,
  });

  final String text;
  final bool isLoading;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool isSizedFullWidth;
  final double height;
  final double? textSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: isSizedFullWidth ? double.infinity : null,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor:
              WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.disabled)) return Colors.grey;
            return backgroundColor;
          }),
          foregroundColor:
              WidgetStateProperty.all<Color?>(foregroundColor ?? Colors.white),
          padding: WidgetStateProperty.all<EdgeInsets>(
            const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
          ),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Sizes.p16),
              side: BorderSide(
                color: foregroundColor ?? AppColor.lightGrey,
                width: 2.0,
              ),
            ),
          ),
          elevation: WidgetStateProperty.all<double>(0.0),
        ),
        onPressed: onPressed,
        child: isLoading
            ? const CircularProgressIndicator()
            : Text(text, textAlign: TextAlign.center),
      ),
    );
  }
}
