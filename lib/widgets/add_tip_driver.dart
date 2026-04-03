import 'package:flutter/material.dart';
import 'package:grocearia_app/providers/order_provider.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:grocearia_app/widgets/custom_text_field_widget.dart';
import 'package:provider/provider.dart';

class AddTipDriver {
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SingleChildScrollView(
          child: Container(
            height: MediaQuery.of(context).size.height * 0.6,
            color: AppColors.whiteColor,
            padding: EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "Add tip for your driver",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Spacer(),
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(Icons.close),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Quick select",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 16),
                  Consumer<OrderProvider>(
                    builder: (context, provider, child) {
                      List<int> tips = [2, 5, 10];

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(tips.length, (index) {
                          final isSelected = provider.selectedTipIndex == index;

                          return GestureDetector(
                            onTap: () {
                              provider.selectTip(index);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primaryColor
                                    : AppColors.borderColor,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primaryColor
                                      : AppColors.borderColor,
                                ),
                              ),
                              child: Text(
                                "\$ ${tips[index]}",
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        }),
                      );
                    },
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Custom amount',
                    style: TextStyle(
                      color: AppColors.textColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  CustomTextField(hintText: '\$ 0.00'),
                  SizedBox(height: 16),
                  Container(
                    padding: EdgeInsets.all(16),
                    width: double.infinity,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.bgColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Payment method',
                          style: TextStyle(
                            color: AppColors.textColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Divider(),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.payment),
                            Spacer(),
                            Text('Groceria Pay'),
                            Spacer(),
                            Icon(Icons.arrow_forward_ios_outlined),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  CustomBtnWidget(btnText: 'Send Tip'),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
