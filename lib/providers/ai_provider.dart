import 'package:flutter/cupertino.dart';

class AiProvider extends ChangeNotifier {
  int currentStep = 0;

  void nextStep() {
    if (currentStep < 2) {
      currentStep++;
      notifyListeners();
    }
  }

  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
      notifyListeners();
    }
  }

  void setStep(int index) {
    currentStep = index;
    notifyListeners();
  }
}
