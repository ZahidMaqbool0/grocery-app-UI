import 'package:flutter/cupertino.dart';
import 'package:grocearia_app/models/card_model.dart';

class CardProvider extends ChangeNotifier {
  final List<CardModel> _cardData = [
    CardModel(imagePath: 'assets/images/cart.png'),
    CardModel(imagePath: 'assets/images/cart.png'),
    CardModel(imagePath: 'assets/images/cart.png'),
  ];

  int _currentIndex = 0;

  List<CardModel> get getCardData => _cardData;
  int get currentIndex => _currentIndex;

  void updateIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}