import 'package:flutter/material.dart';

class NotificationProvider extends ChangeNotifier {
  bool orderUpdates = true;
  bool promotions = true;
  bool tips = false;
  bool systemAlerts = true;

  void toggleOrderUpdates(bool value) {
    orderUpdates = value;
    notifyListeners();
  }

  void togglePromotions(bool value) {
    promotions = value;
    notifyListeners();
  }

  void toggleTips(bool value) {
    tips = value;
    notifyListeners();
  }

  void toggleSystemAlerts(bool value) {
    systemAlerts = value;
    notifyListeners();
  }
}
