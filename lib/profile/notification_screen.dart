import 'package:flutter/material.dart';
import 'package:grocearia_app/providers/navigation_provider.dart';
import 'package:grocearia_app/providers/notification_provider.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/widgets/notifications_tile.dart';
import 'package:provider/provider.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        title: Text('Notifications'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.read<NavigationProvider>().changeIndex(0);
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
          child: Consumer<NotificationProvider>(
            builder: (context, provider, child) {
              return Column(
                children: [
                  NotificationTile(
                    icon: Icons.inventory_2_outlined,
                    title: "Order updates",
                    subtitle: "Get updates on your delivery and order status.",
                    value: provider.orderUpdates,
                    onChanged: provider.toggleOrderUpdates,
                  ),

                  NotificationTile(
                    icon: Icons.card_giftcard,
                    title: "Promotions & deals",
                    subtitle: "Receive special offers and discounts.",
                    value: provider.promotions,
                    onChanged: provider.togglePromotions,
                  ),

                  NotificationTile(
                    icon: Icons.eco_outlined,
                    title: "Groceria tips",
                    subtitle: "Weekly tips for healthy living.",
                    value: provider.tips,
                    onChanged: provider.toggleTips,
                  ),

                  NotificationTile(
                    icon: Icons.info_outline,
                    title: "System alerts",
                    subtitle: "Important updates about your account.",
                    value: provider.systemAlerts,
                    onChanged: provider.toggleSystemAlerts,
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
