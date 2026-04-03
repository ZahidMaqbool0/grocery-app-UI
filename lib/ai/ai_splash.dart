import 'package:flutter/material.dart';
import 'package:grocearia_app/ai/groc_ai_suggestion_screen.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/resources/app_images.dart';

class AiSplash extends StatefulWidget {
  const AiSplash({super.key});

  @override
  State<AiSplash> createState() => _AiSplashState();
}

class _AiSplashState extends State<AiSplash> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => GrocAiSuggestionScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  image: DecorationImage(
                    image: AssetImage(AppImages.aiSplash),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
