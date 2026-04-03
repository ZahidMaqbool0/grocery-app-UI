import 'package:flutter/material.dart';
import 'package:grocearia_app/bottom_navigationbar/main_screen.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 40),

              Container(
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  color: AppColors.discountBackgroundColor,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 50),
              ),

              const SizedBox(height: 20),

              const Text(
                "It's on the way!",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text(
                "Your order has been placed successfully.",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 30),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    buildRow("Order ID", "#93905250"),
                    const SizedBox(height: 10),
                    buildRow("Estimated delivery", "Tomorrow"),
                    const SizedBox(height: 10),
                    buildRow("Payment", "Groceria Pay"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.card_giftcard, color: Colors.green),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "You earned 112 Groceria Points!\nUse them on your next purchase for instant discounts.",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),
              CustomBtnWidget(
                onTap: () {
                  Navigator.push(
                    (context),
                    MaterialPageRoute(builder: (context) => MainScreen()),
                  );
                },
                btnText: 'Track delivery in real time',
                btnBackgroundColor: AppColors.discountBackgroundColor,
              ),

              const SizedBox(height: 10),

              CustomBtnWidget(
                onTap: () {
                  Navigator.pushReplacement(
                    (context),
                    MaterialPageRoute(builder: (context) => MainScreen()),
                  );
                },
                btnText: 'Continue Shopping',
                btnBackgroundColor: AppColors.textLightColor,
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: Colors.grey)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }
}
