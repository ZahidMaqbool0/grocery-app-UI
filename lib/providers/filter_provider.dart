import 'package:flutter/material.dart';

class FilterProvider extends ChangeNotifier {
  String selectedSort = 'low';

  List<String> selectedLifestyle = [];

  void changeSort(String value) {
    selectedSort = value;
    notifyListeners();
  }

  void toggleLifestyle(String value) {
    if (selectedLifestyle.contains(value)) {
      selectedLifestyle.remove(value);
    } else {
      selectedLifestyle.add(value);
    }
    notifyListeners();
  }
}
