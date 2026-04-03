import 'package:flutter/material.dart';
import 'package:grocearia_app/bottom_navigationbar/main_screen.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/screens/auth/login_screen.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';

class LoginWithBiometrics {
  static void BiometricsLogin(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (context) {
        return Scaffold(
          backgroundColor: AppColors.blackColor.withAlpha(150),
          body: Stack(
            children: [
              Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.85,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/groceria logo.png',
                        color: AppColors.primaryColor,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Log in with biometrics',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textColor,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        'Scan your fingerprint.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textColor.withAlpha(130),
                        ),
                      ),

                      SizedBox(height: 12),

                      CustomBtnWidget(
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                          );
                        },
                        btnText: 'Cancel',
                        btnBackgroundColor: AppColors.borderColor.withAlpha(
                          150,
                        ),
                        btnTextColor: AppColors.textColor,
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                bottom: 150,
                left: 0,
                right: 0,
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        (context),
                        MaterialPageRoute(builder: (context) => MainScreen()),
                      );
                    },
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.borderColor.withAlpha(150),
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset('assets/images/fingreprint.png'),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
