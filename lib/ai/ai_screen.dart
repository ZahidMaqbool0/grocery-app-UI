import 'package:flutter/material.dart';
import 'package:grocearia_app/ai/ai_splash.dart';
import 'package:grocearia_app/ai/screen1.dart';
import 'package:grocearia_app/ai/screen2.dart';
import 'package:grocearia_app/ai/screen3.dart';
import 'package:grocearia_app/providers/ai_provider.dart';
import 'package:grocearia_app/resources/app_colors.dart';
import 'package:grocearia_app/widgets/custom_icon_btn.dart';
import 'package:provider/provider.dart';

class AiScreen extends StatefulWidget {
  const AiScreen({super.key});

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  final PageController _controller = PageController();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AiProvider>();

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.whiteColor,

        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, color: AppColors.blackColor),
        ),

        title: Row(
          children: [
            Expanded(
              child: Row(
                children: List.generate(3, (index) {
                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 3),
                      height: 4,
                      decoration: BoxDecoration(
                        color: index <= provider.currentStep
                            ? AppColors.discountBackgroundColor
                            : AppColors.discountBackgroundColor.withValues(
                                alpha: 0.2,
                              ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  );
                }),
              ),
            ),

            SizedBox(width: 10),

            Text("${provider.currentStep + 1}/3"),
          ],
        ),
      ),

      body: PageView(
        controller: _controller,

        onPageChanged: (index) {
          context.read<AiProvider>().setStep(index);
        },

        children: [Screen1(), Screen2(), Screen3()],
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: CustomIconBtn(
          btnText: provider.currentStep == 2 ? 'Save Continue' : 'Continue',
          btnBackgroundColor: AppColors.primaryColor,
          onTap: () {
            if (provider.currentStep < 2) {
              _controller.nextPage(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeIn,
              );
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AiSplash()),
              );
            }
          },
        ),
      ),
    );
  }
}
