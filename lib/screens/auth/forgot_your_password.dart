import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/screens/auth/enter_reset_code.dart';
import 'package:grocearia_app/screens/auth/login_screen.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:grocearia_app/widgets/custom_text_field_widget.dart';

class ForgotYourPassword extends StatelessWidget {
  const ForgotYourPassword({super.key});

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
                  'assets/images/forgot_password.png',
                  fit: BoxFit.fitWidth,
                ),
                SizedBox(height: 8),
                Center(
                  child: Text(
                    'Forgot your password?',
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
                    'We’ll send a reset code to your registered email or phone.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textColor.withAlpha(128),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Text('Email or phone number', textAlign: TextAlign.start),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Enter your email or phone number',
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 16),
                CustomBtnWidget(
                  onTap: () {
                    Navigator.pushReplacement(
                      (context),
                      MaterialPageRoute(builder: (context) => EnterResetCode()),
                    );
                  },
                  btnText: 'Send Code',
                ),
                SizedBox(height: 16),
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: "Remembered your password? ",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textColor.withAlpha(128),
                      ),
                      children: [
                        TextSpan(
                          text: "Log In",
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushReplacement(
                                (context),
                                MaterialPageRoute(
                                  builder: (context) => LoginScreen(),
                                ),
                              );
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
