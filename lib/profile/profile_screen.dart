import 'package:flutter/material.dart';
import 'package:grocearia_app/profile/address.dart';
import 'package:grocearia_app/profile/edit_profile.dart';
import 'package:grocearia_app/profile/favorites.dart';
import 'package:grocearia_app/profile/notification_screen.dart';
import 'package:grocearia_app/profile/payment.dart';
import 'package:grocearia_app/profile/setting.dart';
import 'package:grocearia_app/profile/vouchers.dart';
import 'package:grocearia_app/providers/navigation_provider.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/resources/app_images.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:grocearia_app/widgets/custom_icon_btn.dart';
import 'package:grocearia_app/widgets/profile_cart.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.bgColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.asset(
                          AppImages.profileImage,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Sarah Johnson'),
                            Text('sarah@groceria.com'),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            (context),
                            MaterialPageRoute(
                              builder: (context) => EditProfile(),
                            ),
                          );
                        },
                        child: Icon(Icons.edit),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  padding: EdgeInsets.all(16),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 100,
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          image: DecorationImage(
                            image: AssetImage(AppImages.logoImage),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        '\$200.50',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 40,
                          color: AppColors.whiteColor,
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: CustomBtnWidget(
                              btnText: 'View details',
                              btnBackgroundColor: AppColors.whiteColor,
                              btnTextColor: AppColors.textColor,
                              btnHeight: 40,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: CustomIconBtn(
                              btnText: 'Top Up',
                              btnHeight: 40,
                              btnTextColor: AppColors.whiteColor,
                              btnBackgroundColor:
                                  AppColors.discountBackgroundColor,
                              btnBorderRadius: BorderRadius.circular(100),
                              leading: Icon(
                                Icons.arrow_upward,
                                color: AppColors.whiteColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'My Activity',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(height: 16),
                ProfileCart(
                  leftIcon: Icons.shopping_bag_outlined,
                  title: "My Order",
                  rightIcon: Icons.arrow_forward_ios,
                ),
                SizedBox(height: 16),
                ProfileCart(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => Favorites()),
                    );
                  },
                  leftIcon: Icons.favorite_border,
                  title: "My Favorites",
                  rightIcon: Icons.arrow_forward_ios,
                ),
                SizedBox(height: 16),
                ProfileCart(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Vouchers()),
                    );
                  },
                  leftIcon: Icons.card_giftcard_outlined,
                  title: "Promotions & Vouchers",
                  rightIcon: Icons.arrow_forward_ios,
                ),
                SizedBox(height: 20),
                Text(
                  'Account Settings',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(height: 16),
                ProfileCart(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Address()),
                    );
                  },
                  leftIcon: Icons.location_on,
                  title: "Address",
                  rightIcon: Icons.arrow_forward_ios,
                ),
                SizedBox(height: 16),
                ProfileCart(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Payment()),
                    );
                  },
                  leftIcon: Icons.payment_outlined,
                  title: "Payment Method",
                  rightIcon: Icons.arrow_forward_ios,
                ),
                SizedBox(height: 16),
                ProfileCart(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NotificationScreen(),
                      ),
                    );
                  },
                  leftIcon: Icons.notifications_outlined,
                  title: "Notifications",
                  rightIcon: Icons.arrow_forward_ios,
                ),
                SizedBox(height: 16),
                ProfileCart(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Setting()),
                    );
                  },
                  leftIcon: Icons.settings,
                  title: "Settings",
                  rightIcon: Icons.arrow_forward_ios,
                ),
                SizedBox(height: 30),
                CustomIconBtn(
                  btnText: 'Log out',
                  leading: Padding(
                    padding: const EdgeInsets.only(right: 30),
                    child: Icon(Icons.login),
                  ),
                  btnWidth: double.infinity,
                  btnHeight: 100,
                  btnBackgroundColor: AppColors.discountBackgroundColor
                      .withValues(alpha: 0.5),
                  btnTextColor: AppColors.blackColor,
                ),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
