import 'package:flutter/material.dart';
import 'package:coffee_shop_app/src/constants/app_sizes.dart';

class PrimaryGradientButton extends StatelessWidget {
  const PrimaryGradientButton({
    super.key,
    this.text,
    this.child,
    this.isLoading = false,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.isSizedFullWidth = false,
    this.textSize,
    this.height = Sizes.p48,
  }) : assert(
          (child == null && text != null) || (child != null && text == null),
          'Either a child widget or text must be provided, but not both.',
        );

  final String? text;
  final Widget? child;
  final bool isLoading;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final bool isSizedFullWidth;
  final double height;
  final double? textSize;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: isSizedFullWidth ? double.infinity : null,
      child: Material(
        borderRadius: BorderRadius.circular(16),
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Ink(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF25ACFF), Color(0xFF9599E2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: isLoading
                  ? const CircularProgressIndicator()
                  : child ??
                      Text(
                        text!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: textColor ?? Colors.white,
                          fontSize: textSize ?? 18,
                        ),
                      ),
            ),
          ),
        ),
      ),
    );
  }
}
