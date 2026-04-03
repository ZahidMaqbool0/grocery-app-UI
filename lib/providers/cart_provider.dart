import 'package:flutter/cupertino.dart';
import 'package:grocearia_app/models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<ProductModel> _cart = [];

  List<ProductModel> get getCart => _cart;

  void toggleCart(ProductModel product) {
    if (isInCart(product)) {
      _cart.removeWhere((item) => item.id == product.id);
    } else {
      _cart.add(product);
    }
    notifyListeners();
  }

  bool isInCart(ProductModel product) {
    return _cart.any((item) => item.id == product.id);
  }

  // Get Item Count in Cart

  void controlQuantity(int id, bool isIncrement) {
    for (var item in _cart) {
      if (item.id == id) {
        if (isIncrement) {
          item.cartQuantity++;
        } else {
          if (item.cartQuantity > 1) {
            item.cartQuantity--;
          }
        }
      }
    }

    notifyListeners();
  }

  // Get Total Amount
  double get getTotalAmount {
    return _cart.fold(
      0.0,
      (sum, item) => sum + (item.price * item.cartQuantity),
    );
  }
}
