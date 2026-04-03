import 'package:flutter/material.dart';
import 'package:grocearia_app/resources/app_colors.dart';

class ProfileCart extends StatelessWidget {
  final IconData leftIcon;
  final String title;
  final IconData rightIcon;
  final VoidCallback? onTap;

  const ProfileCart({
    super.key,
    required this.leftIcon,
    required this.title,
    required this.rightIcon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: EdgeInsets.all(12),
        //margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.bgColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(leftIcon, size: 30),

            SizedBox(width: 10),

            Expanded(child: Text(title, style: const TextStyle(fontSize: 14))),

            Icon(rightIcon, size: 20, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
