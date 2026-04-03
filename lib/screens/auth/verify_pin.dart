import 'package:flutter/material.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/screens/auth/enable_biometrics.dart';
import 'package:grocearia_app/screens/home/home_screen.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:pinput/pinput.dart';

class VerifyPin extends StatelessWidget {
  const VerifyPin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          spacing: 60.0,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10,),
            Text('Welcome back 👋', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500, color: AppColors.textColor),),
            Center(child: Image.asset('assets/images/groceria logo.png', color: AppColors.primaryColor,)),
            Column(
              children: [
                Pinput(
                  length: 6,

                ),
                SizedBox(height: 8,),
                Text('Enter your PIN', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w300, color: AppColors.textColor.withAlpha(130),),),
              ],
            ),
            CustomBtnWidget(onTap:(){
              EnableBiometrics.show(context);
            }, btnText: 'Verify Pin',),
          ],
        ),
      ),
    );
  }
}
