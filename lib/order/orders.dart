import 'package:flutter/material.dart';
import 'package:grocearia_app/order/order_detailed_screen.dart';
import 'package:grocearia_app/providers/navigation_provider.dart';
import 'package:grocearia_app/providers/order_provider.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/widgets/OrderCard.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:provider/provider.dart';

class Orders extends StatelessWidget {
  const Orders({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        title: Text('Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.read<NavigationProvider>().changeIndex(1);
          },
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.card_giftcard),
                    ),
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 10),
                Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.notifications_none),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          "2",
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomBtnWidget(
                      onTap: () {
                        context.read<OrderProvider>().changeTab(0);
                      },
                      btnText: 'Active',
                      btnBackgroundColor:
                          context.watch<OrderProvider>().selectedIndex == 0
                          ? AppColors.primaryColor
                          : AppColors.bgColor,
                      btnTextColor:
                          context.read<OrderProvider>().selectedIndex == 0
                          ? AppColors.whiteColor
                          : AppColors.blackColor,
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: CustomBtnWidget(
                      onTap: () {
                        context.read<OrderProvider>().changeTab(1);
                      },
                      btnText: 'Past Orders',
                      btnBackgroundColor:
                          context.watch<OrderProvider>().selectedIndex == 1
                          ? AppColors.primaryColor
                          : AppColors.bgColor,
                      btnTextColor:
                          context.read<OrderProvider>().selectedIndex == 1
                          ? AppColors.whiteColor
                          : AppColors.blackColor,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Consumer<OrderProvider>(
                builder: (context, provider, child) {
                  final data = provider.selectedIndex == 0
                      ? provider.activeOrders
                      : provider.pastOrders;

                  return Expanded(
                    child: ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final order = data[index];
                        return OrderCard(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    OrderDetailedScreen(orderModel: order),
                              ),
                            );
                          },
                          order: order,
                          isPast: provider.selectedIndex == 1,
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
