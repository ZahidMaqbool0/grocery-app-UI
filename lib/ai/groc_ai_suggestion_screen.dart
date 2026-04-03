import 'package:flutter/material.dart';
import 'package:grocearia_app/ai/add_items.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/resources/app_images.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';

class GrocAiSuggestionScreen extends StatelessWidget {
  const GrocAiSuggestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(title: Text('''Groc's AI Suggestions''')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                textAlign: TextAlign.center,
                '''Hey Sarah! Here's what I've prepared based on your recent orders''',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textColor,
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.blueLightColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  textAlign: TextAlign.start,
                  '''92% match to your usual list''',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textColor,
                  ),
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Vegetable',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textColor,
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.blueLightColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.blueLightColor,
                        image: DecorationImage(
                          image: AssetImage(AppImages.image10),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Baby Spinach'),
                          Text('\$8.99'),
                          Text(
                            'AI Suggested',
                            style: TextStyle(
                              color: AppColors.discountBackgroundColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.check_circle, color: AppColors.primaryColor),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.blueLightColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.blueLightColor,
                        image: DecorationImage(
                          image: AssetImage(AppImages.image7),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Baby Spinach'),
                          Text('\$8.99'),
                          Text(
                            'AI Suggested',
                            style: TextStyle(
                              color: AppColors.discountBackgroundColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.check_circle_outline,
                      color: AppColors.blackColor,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.blueLightColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.blueLightColor,
                        image: DecorationImage(
                          image: AssetImage(AppImages.image8),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Baby Spinach'),
                          Text('\$8.99'),
                          Text(
                            'AI Suggested',
                            style: TextStyle(
                              color: AppColors.discountBackgroundColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.check_circle, color: AppColors.primaryColor),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.blueLightColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.blueLightColor,
                        image: DecorationImage(
                          image: AssetImage(AppImages.image6),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Baby Spinach'),
                          Text('\$8.99'),
                          Text(
                            'AI Suggested',
                            style: TextStyle(
                              color: AppColors.discountBackgroundColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.check_circle_outline,
                      color: AppColors.blackColor,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Dairy',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textColor,
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.blueLightColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.blueLightColor,
                        image: DecorationImage(
                          image: AssetImage(AppImages.image1),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Baby Spinach'),
                          Text('\$8.99'),
                          Text(
                            'AI Suggested',
                            style: TextStyle(
                              color: AppColors.discountBackgroundColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.check_circle, color: AppColors.primaryColor),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.blueLightColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.blueLightColor,
                        image: DecorationImage(
                          image: AssetImage(AppImages.image3),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Baby Spinach'),
                          Text('\$8.99'),
                          Text(
                            'AI Suggested',
                            style: TextStyle(
                              color: AppColors.discountBackgroundColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.check_circle_outline,
                      color: AppColors.blackColor,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.blueLightColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.blueLightColor,
                        image: DecorationImage(
                          image: AssetImage(AppImages.image10),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Baby Spinach'),
                          Text('\$8.99'),
                          Text(
                            'AI Suggested',
                            style: TextStyle(
                              color: AppColors.discountBackgroundColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.check_circle_outline,
                      color: AppColors.blackColor,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              CustomBtnWidget(
                btnText: 'Add planner',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AddItems()),
                  );
                },
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
