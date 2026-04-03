import 'package:flutter/material.dart';
import 'package:grocearia_app/bottom_navigationbar/main_screen.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/resources/app_images.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';

class ReadyPlan extends StatelessWidget {
  const ReadyPlan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppImages.screen4),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Your weekly plan is ready',
                style: TextStyle(
                  color: AppColors.textColor,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 16),
              Text(
                '''simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s''',
                textAlign: TextAlign.justify,
                style: TextStyle(
                  color: AppColors.textLightColor,
                  fontWeight: FontWeight.w300,
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 16),
              CustomBtnWidget(btnText: 'View Cart'),
              SizedBox(height: 16),
              CustomBtnWidget(
                btnText: 'Back to Home',
                btnBackgroundColor: AppColors.bgColor,
                btnTextColor: AppColors.blackColor,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MainScreen()),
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
