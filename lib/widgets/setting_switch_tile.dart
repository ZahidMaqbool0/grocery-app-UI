import 'package:flutter/material.dart';
import 'package:grocearia_app/resources/app_colors.dart';

class SettingSwitchTile extends StatefulWidget {
  final IconData icon;
  final String title;

  const SettingSwitchTile({super.key, required this.icon, required this.title});

  @override
  State<SettingSwitchTile> createState() => _SettingSwitchTileState();
}

class _SettingSwitchTileState extends State<SettingSwitchTile> {
  bool isOn = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(widget.icon, size: 22),
          const SizedBox(width: 12),

          Expanded(child: Text(widget.title)),

          Switch(
            value: isOn,
            onChanged: (value) {
              setState(() {
                isOn = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
