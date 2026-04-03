import 'package:flutter/material.dart';

class SmallVoucher extends StatelessWidget {
  final String title;
  final String sub;
  final String code;

  const SmallVoucher({
    super.key,
    required this.title,
    required this.sub,
    required this.code,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.green),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 4),
          Text(sub, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 6),
          Text(code, style: const TextStyle(fontSize: 12, color: Colors.green)),
        ],
      ),
    );
  }
}
