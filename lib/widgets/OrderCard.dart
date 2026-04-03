import 'package:flutter/material.dart';
import 'package:grocearia_app/models/order_model.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:grocearia_app/widgets/custom_icon_btn.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final bool isPast;
  final VoidCallback onTap;

  const OrderCard({
    super.key,
    required this.order,
    required this.isPast,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(order.image.toString()),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.orderId.toString(),
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 4),
                      Text(
                        order.name ?? "Items Name Null",
                        style: TextStyle(color: Colors.grey.shade600),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        isPast
                            ? "Delivered on ${order.deliveryTime}"
                            : order.deliveryTime ?? "",
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isPast
                        ? AppColors.discountBackgroundColor
                        : AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.status.toString(),
                    style: TextStyle(
                      fontSize: 12,
                      color: isPast
                          ? AppColors.whiteColor
                          : AppColors.whiteColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Total"),
                Text(
                  "\$${order.total}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            if (isPast) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: CustomBtnWidget(
                      btnText: 'Get Started',
                      btnHeight: 40,
                      btnTextColor: AppColors.blackColor,
                      btnBackgroundColor: AppColors.bgColor,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CustomIconBtn(
                      btnText: 'Get Started',
                      btnBackgroundColor: AppColors.primaryColor,
                      btnTextColor: AppColors.whiteColor,
                      btnHeight: 40,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
