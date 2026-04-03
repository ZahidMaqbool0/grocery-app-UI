import 'package:flutter/material.dart';

class CustomIconBtn extends StatelessWidget {
  final VoidCallback? onTap;
  final String btnText;
  final double? btnWidth;
  final double? btnHeight;
  final Color? btnBackgroundColor;
  final Color? btnTextColor;
  final BorderRadius? btnBorderRadius;
  final Widget? leading;

  const CustomIconBtn({
    super.key,
    required this.btnText,
    this.onTap,
    this.btnWidth,
    this.btnHeight,
    this.btnBackgroundColor,
    this.btnTextColor,
    this.btnBorderRadius,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    final radius = btnBorderRadius ?? BorderRadius.circular(100);
    return Material(
      color: btnBackgroundColor ?? Colors.blue,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          width: btnWidth ?? double.infinity,
          height: btnHeight ?? 50,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(borderRadius: radius),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leading != null) ...[
                SizedBox(width: 20, height: 20, child: leading),
                const SizedBox(width: 8),
              ],

              Text(
                btnText,
                style: TextStyle(
                  color: btnTextColor ?? Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
