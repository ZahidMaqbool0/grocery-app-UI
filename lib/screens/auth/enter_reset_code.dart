import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/screens/auth/create_new_password.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:grocearia_app/widgets/custom_text_field_widget.dart';
import 'package:pinput/pinput.dart';

class EnterResetCode extends StatelessWidget {
  const EnterResetCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  'assets/images/forgot_password5.png',
                  fit: BoxFit.fitWidth,
                ),
                SizedBox(height: 8),
                Center(
                  child: Text(
                    'Enter reset code',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textColor,
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    'We’ve sent a 6-digit code to your email.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textColor.withAlpha(128),
                    ),
                  ),
                ),
                SizedBox(height: 32),
                Pinput(length: 6),
                SizedBox(height: 32),
                CustomBtnWidget(
                  onTap: () {
                    Navigator.pushReplacement(
                      (context),
                      MaterialPageRoute(
                        builder: (context) => CreateNewPassword(),
                      ),
                    );
                  },
                  btnText: 'Verify',
                ),
                SizedBox(height: 16),
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Didn’t get the code?",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textColor.withAlpha(128),
                      ),
                      children: [
                        TextSpan(
                          text: "Resend",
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
