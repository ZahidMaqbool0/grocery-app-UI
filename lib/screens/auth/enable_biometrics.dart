import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/screens/auth/login_screen.dart';
import 'package:grocearia_app/screens/auth/login_with_biometrics.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';

class EnableBiometrics {
  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            height: 450,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Dialog(
              insetPadding: EdgeInsets.zero,
              backgroundColor: AppColors.whiteColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Enable biometrics?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textColor,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Use your fingerprint or Face ID to log in faster and confirm transactions.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textColor.withAlpha(130),
                    ),
                  ),
                  SizedBox(height: 8),
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.borderColor.withAlpha(150),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Image.asset(
                      'assets/images/fingreprint.png',
                      width: 100,
                    ),
                  ),
                  SizedBox(height: 8),
                  CustomBtnWidget(
                    onTap: () {
                      LoginWithBiometrics.BiometricsLogin(context);
                    },
                    btnText: 'Enable',
                  ),
                  SizedBox(height: 8),
                  CustomBtnWidget(
                    onTap: () {
                      Navigator.push(
                        (context),
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    btnText: 'Not now',
                    btnBackgroundColor: AppColors.borderColor.withAlpha(150),
                    btnTextColor: AppColors.textColor,
                  ),
                  SizedBox(height: 8),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: "By continuing, you agree to our ",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textColor.withAlpha(128),
                      ),
                      children: [
                        TextSpan(
                          text: "Terms & Privacy Policy.",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              print("Clicked");
                            },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
