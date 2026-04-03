import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:grocearia_app/models/order_model.dart';
import 'package:grocearia_app/order/track_order.dart';
import 'package:grocearia_app/providers/order_provider.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/resources/app_images.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:grocearia_app/widgets/custom_icon_btn.dart';
import 'package:provider/provider.dart';

class OrderDetailedScreen extends StatelessWidget {
  final OrderModel orderModel;

  const OrderDetailedScreen({super.key, required this.orderModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        title: Text(
          'Order #${orderModel.orderId}',
          style: TextStyle(fontSize: 20),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
              decoration: BoxDecoration(
                color: AppColors.discountBackgroundColor.withValues(alpha: .3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(orderModel.status.toString()),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 16),
                Divider(),
                SizedBox(height: 16),
                Text(
                  'Arriving today, ${orderModel.orderDate.toString()}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: Consumer<OrderProvider>(
                    builder: (context, provider, child) {
                      return EasyStepper(
                        fitWidth: true,
                        showScrollbar: false,
                        padding: EdgeInsets.all(0),
                        disableScroll: true,
                        defaultStepBorderType: BorderType.normal,
                        activeStepBorderType: BorderType.normal,
                        activeStepBackgroundColor: AppColors.primaryColor,
                        activeStep: provider.getActiveStep(orderModel.status),
                        lineStyle: LineStyle(
                          lineType: LineType.normal,
                          defaultLineColor: AppColors.borderColor,
                          finishedLineColor: AppColors.primaryColor,
                          lineThickness: 3,
                        ),
                        steps: [
                          EasyStep(icon: Icon(Icons.check), title: 'Confirmed'),
                          EasyStep(icon: Icon(Icons.check), title: 'Packed'),
                          EasyStep(
                            icon: Icon(Icons.check),
                            title: 'On the Way',
                          ),
                          EasyStep(icon: Icon(Icons.check), title: 'Delivered'),
                        ],
                      );
                    },
                  ),
                ),

                SizedBox(height: 16),
                Divider(),
                SizedBox(height: 8),
                Text(
                  'Track delivery',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage(AppImages.mapImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: 16),
                SizedBox(height: 16),
                CustomIconBtn(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            TrackOrder(orderModel: orderModel),
                      ),
                    );
                  },
                  btnText: 'Track now',
                  btnBackgroundColor: AppColors.primaryColor,
                  leading: Icon(
                    Icons.local_shipping,
                    color: AppColors.whiteColor,
                  ),
                ),
                SizedBox(height: 16),
                Divider(color: AppColors.borderColor),
                SizedBox(height: 16),
                Text(
                  'Order Items',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textColor,
                  ),
                ),
                Consumer<OrderProvider>(
                  builder: (context, provider, child) {
                    final items = provider.visibleOrder;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...List.generate(items.length, (index) {
                          final item = items[index];
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(item.image.toString()),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.name ?? "Item"),
                                    context.read<OrderProvider>().showAll ==
                                            false
                                        ? Text(
                                            '+ ${context.read<OrderProvider>().activeOrders.length} more',
                                          )
                                        : SizedBox(),
                                  ],
                                ),
                              ],
                            ),
                          );
                        }),

                        const SizedBox(height: 10),

                        CustomBtnWidget(
                          btnText: provider.showAll
                              ? 'Show Less'
                              : 'View All Items',
                          onTap: () {
                            context.read<OrderProvider>().toggleShowAll();
                          },
                        ),
                      ],
                    );
                  },
                ),

                SizedBox(height: 16),
                SizedBox(height: 16),
                Divider(color: AppColors.borderColor),
                SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Payment Summary',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textColor,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'subtotal (3 items)',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                          ),
                        ),
                        Text(
                          '${orderModel.price}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Shipping Fee',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                          ),
                        ),
                        Text(
                          '\$${5.00}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Voucher Discount',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                          ),
                        ),
                        Text(
                          '-\$${1.25}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.discountBackgroundColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Paid with',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                          ),
                        ),
                        Text(
                          'Groceria Pay',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4),
                    Divider(color: AppColors.borderColor),
                    SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textColor,
                          ),
                        ),
                        Text(
                          '\$${orderModel.price! + 5 - 1.25}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Divider(color: AppColors.borderColor),
                SizedBox(height: 4),
                Text(
                  'Your driver',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        image: DecorationImage(
                          image: AssetImage(AppImages.profileImage),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          orderModel.driverName.toString(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                          ),
                        ),
                        Text(
                          orderModel.vehicle.toString(),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: CustomIconBtn(
                        btnText: 'Call',
                        btnBackgroundColor: AppColors.bgColor,
                        btnTextColor: AppColors.blackColor,
                        leading: Icon(Icons.call, color: AppColors.blackColor),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: CustomIconBtn(
                        btnText: 'Chat',
                        btnBackgroundColor: AppColors.primaryColor,
                        leading: Icon(Icons.chat, color: AppColors.whiteColor),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Divider(color: AppColors.borderColor),
                SizedBox(height: 8),
                Text(
                  'Ordered on April 13 2026 ${orderModel.orderDate.toString()} Order ID #${orderModel.orderId}',
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textLightColor,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Need help? ',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Contact support',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.discountBackgroundColor.withValues(
                            alpha: .9,
                          ),
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
