import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/screens/auth/login_screen.dart';
import 'package:grocearia_app/screens/auth/verify_pin.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:grocearia_app/widgets/custom_icon_btn.dart';
import 'package:grocearia_app/widgets/custom_text_field_widget.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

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
                  'Welcome to Groceria!',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w300,
                    color: AppColors.textColor.withAlpha(128),
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Create your account',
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
                  hintText: 'Create a password',
                  keyboardType: TextInputType.text,
                ),

                SizedBox(height: 16),
                Text('Confirm Password'),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Re-enter your password',
                  keyboardType: TextInputType.text,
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

                SizedBox(height: 32),
                CustomBtnWidget(
                  onTap: () {
                    Navigator.pushReplacement(
                      (context),
                      MaterialPageRoute(builder: (context) => VerifyPin()),
                    );
                  },
                  btnText: 'Sign Up',
                  btnBackgroundColor: AppColors.primaryColor,
                  btnTextColor: AppColors.whiteColor,
                ),

                SizedBox(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: Divider(height: 1, color: AppColors.borderColor),
                    ),
                    Text(' or sign up with '),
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
                      "Already have an account?",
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
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: Text(
                        "Log In",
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
