import 'package:flutter/material.dart';
import 'package:grocearia_app/cart/select_payment_method.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';

class ConfirmLocationScreen extends StatelessWidget {
  const ConfirmLocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/map.png', fit: BoxFit.cover),
          ),

          Positioned(
            top: 50,
            left: 16,
            child: CircleAvatar(
              backgroundColor: AppColors.primaryColor,
              child: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back, color: AppColors.whiteColor),
              ),
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.green),
                      const SizedBox(width: 8),
                      const Expanded(child: Text("1234 Park Avenue\nNew York")),
                      CustomBtnWidget(
                        btnWidth: 80,
                        btnHeight: 40,
                        btnText: 'Edit',
                        btnBackgroundColor: AppColors.discountBackgroundColor,
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Divider(color: AppColors.borderColor),
                  SizedBox(height: 16),
                  CustomBtnWidget(
                    onTap: () {
                      Navigator.push(
                        (context),
                        MaterialPageRoute(
                          builder: (context) => SelectPaymentMethod(),
                        ),
                      );
                    },
                    btnText: 'Confirm Location',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
