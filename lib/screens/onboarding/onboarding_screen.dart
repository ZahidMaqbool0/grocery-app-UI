import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/providers/onboarding_providers.dart';
import 'package:grocearia_app/screens/auth/login_screen.dart';
import 'package:grocearia_app/widgets/custom_btn_widget.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: Consumer<OnboardingProviders>(
          builder: (context, provider, child) {
            bool isLast = provider.getPageCurentIndex ==
                provider.onboardingData.length - 1;
            return Column(
              children: [
                Expanded(child: PageView.builder(
                  controller: provider.pageController,
                  itemCount: provider.onboardingData.length,
                  onPageChanged: provider.onPageChanged,
                  itemBuilder: (context, index) {
                    final data = provider.onboardingData[index];

                    return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            color: AppColors.primaryColor,
                            width: double.infinity,
                            height: 400,
                            child: Image.asset(data.imagePath, width: double.infinity, height: 400, fit: BoxFit.cover,),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(height: 16,),
                                Text(data.heading, textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textColor, ),),
                                SizedBox(height: 8,),
                                Text(data.description,textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.textColor.withAlpha(130)),),
                              ],
                            ),
                          )
                        ]);
                  },
                ),),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          provider.onboardingData.length,
                              (dotIndex) {
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: provider.getPageCurentIndex == dotIndex ? 12 : 8,
                              height: provider.getPageCurentIndex == dotIndex ? 12 : 8,
                              decoration: BoxDecoration(
                                color: provider.getPageCurentIndex == dotIndex
                                    ? AppColors.primaryColor
                                    : AppColors.primaryColor.withAlpha(130),
                                shape: BoxShape.circle,
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 16,),
                      CustomBtnWidget(

                        btnText: provider.getPageCurentIndex ==
                            provider.onboardingData.length - 1
                            ? "Get Started"
                            : "Next",
                        btnTextColor: AppColors.whiteColor,
                        btnBackgroundColor: AppColors.primaryColor,
                        onTap: () {
                          if (provider.getPageCurentIndex ==
                              provider.onboardingData.length - 1) {
                            Navigator.pushReplacement((context), MaterialPageRoute(builder: (context) => LoginScreen()));
                          } else {
                            provider.nextPage();
                          }
                        },
                      ),
                      SizedBox(height: 16,),

                           Column(
                        children: [
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              text: "By continuing, you agree to our ",
                              style: TextStyle(
                                fontSize: 14,
                                color: isLast? AppColors.textColor.withAlpha(128) : Colors.transparent,
                              ),
                              children: [
                                TextSpan(
                                  text: "Terms & Privacy Policy.",
                                  style: TextStyle(
                                    color: isLast?AppColors.primaryColor:Colors.transparent,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      if(isLast){

                                      }
                                    },
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 16),
                        ],
                      )
                    ],
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}
