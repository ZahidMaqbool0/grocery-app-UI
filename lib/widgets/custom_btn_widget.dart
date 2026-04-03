import 'package:flutter/material.dart';
import 'package:grocearia_app/resources/app_colors.dart';

class CustomBtnWidget extends StatelessWidget {
  final VoidCallback? onTap;
  final String btnText;
  final double? btnWidth;
  final double? btnHeight;
  final Color? btnBackgroundColor;
  final Color? btnTextColor;
  final BorderRadius? btnBorderRadius;

  const CustomBtnWidget({
    super.key,
    required this.btnText,
    this.btnWidth,
    this.btnHeight,
    this.btnBackgroundColor,
    this.btnTextColor,
    this.onTap,
    this.btnBorderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final radius = btnBorderRadius ?? BorderRadius.circular(100);

    return Material(
      color: btnBackgroundColor ?? AppColors.primaryColor,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        highlightColor: AppColors.whiteColor.withAlpha(128),
        child: Container(
          width: btnWidth ?? double.infinity,
          height: btnHeight ?? 50,
          alignment: Alignment.center,
          decoration: BoxDecoration(borderRadius: radius),
          child: Text(
            btnText,
            style: TextStyle(
              color: btnTextColor ?? Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
