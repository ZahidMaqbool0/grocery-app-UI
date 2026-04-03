import 'package:flutter/cupertino.dart';
import 'package:grocearia_app/models/onboarding_model.dart';

class OnboardingProviders extends ChangeNotifier{
  List<OnboardingModel> _data = [
    OnboardingModel(imagePath: 'assets/images/onboarding_1.png', heading: 'Fresh Groceries, Delivered Every Day', description: 'Handpicked local produce delivered fresh from nearby farms to you.'),
    OnboardingModel(imagePath: 'assets/images/onboarding_2.png', heading: 'Shop Smarter, Save Time and Money', description: 'Compare prices, find deals, and check out faster every single time.'),
    OnboardingModel(imagePath: 'assets/images/onboarding_3.png', heading: 'Fast Delivery,  Right When You Need', description: 'Track your order live and receive groceries exactly when expected.'),
  ];

  int _pageCurentIndex = 0;
  final PageController pageController = PageController();
  List<OnboardingModel> get onboardingData => _data;
  int get getPageCurentIndex => _pageCurentIndex;


  void onPageChanged(int index) {
    _pageCurentIndex = index;
    notifyListeners();
  }

  void nextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
    );
  }

  @override
  void dispose() {
    pageController.dispose(); // very important 🔥
    super.dispose();
  }

}