import 'package:flutter/material.dart';
import 'package:grocearia_app/bottom_navigationbar/main_screen.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/screens/auth/forgot_your_password.dart';
import 'package:grocearia_app/screens/auth/signup_screen.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:grocearia_app/widgets/custom_icon_btn.dart';
import 'package:grocearia_app/widgets/custom_text_field_widget.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome back 👋',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w300,
                    color: AppColors.textColor.withAlpha(128),
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Log in to continue',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textColor,
                  ),
                ),
                SizedBox(height: 16),
                Text('Email or phone number'),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Enter your email or phone number',
                  keyboardType: TextInputType.emailAddress,
                ),

                SizedBox(height: 16),
                Text('Password'),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Enter your password',
                  keyboardType: TextInputType.text,
                ),

                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pushReplacement(
                          (context),
                          MaterialPageRoute(
                            builder: (context) => ForgotYourPassword(),
                          ),
                        );
                      },
                      focusColor: AppColors.whiteColor,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Forgot password?',
                          style: TextStyle(
                            fontSize: 14,
                            decoration: TextDecoration.underline,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 32),
                CustomBtnWidget(
                  onTap: () {
                    Navigator.pushReplacement(
                      (context),
                      MaterialPageRoute(builder: (context) => MainScreen()),
                    );
                  },
                  btnText: 'Login',
                  btnBackgroundColor: AppColors.primaryColor,
                  btnTextColor: AppColors.whiteColor,
                ),

                SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: Divider(height: 1, color: AppColors.borderColor),
                    ),
                    Text(' or continue with '),
                    Expanded(
                      child: Divider(height: 1, color: AppColors.borderColor),
                    ),
                  ],
                ),
                SizedBox(height: 32),

                CustomIconBtn(
                  btnText: 'Continue with Google',
                  btnBackgroundColor: Colors.transparent,
                  btnTextColor: AppColors.textColor,
                  leading: Image.asset('assets/images/google_icon.png'),
                ),
                SizedBox(height: 8),
                CustomIconBtn(
                  btnText: 'Continue with Google',
                  btnBackgroundColor: Colors.transparent,
                  btnTextColor: AppColors.textColor,
                  leading: Image.asset('assets/images/apple_icon.png'),
                ),

                SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don’t have an account?",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textColor.withAlpha(128),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          (context),
                          MaterialPageRoute(
                            builder: (context) => SignupScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
