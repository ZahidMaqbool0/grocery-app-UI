import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/screens/auth/login_screen.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:grocearia_app/widgets/custom_text_field_widget.dart';

class CreateNewPassword extends StatelessWidget {
  const CreateNewPassword({super.key});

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
                  'assets/images/forgot_password4.png',
                  fit: BoxFit.fitWidth,
                ),
                SizedBox(height: 8),
                Center(
                  child: Text(
                    'Create a new password',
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
                    'Make sure it’s at least 8 characters long.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w300,
                      color: AppColors.textColor.withAlpha(128),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                Text('New Password', textAlign: TextAlign.start),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Create a new password',
                  keyboardType: TextInputType.emailAddress,
                ),
                Text('Confirm Password', textAlign: TextAlign.start),
                SizedBox(height: 8),
                CustomTextField(
                  hintText: 'Re-enter your password',
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 16),
                CustomBtnWidget(
                  onTap: () {
                    Navigator.pushReplacement(
                      (context),
                      MaterialPageRoute(builder: (context) => LoginScreen()),
                    );
                  },
                  btnText: 'Reset Password',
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
