import 'package:flutter/material.dart';
import 'package:grocearia_app/cart/my_cart_screen.dart';
import 'package:grocearia_app/order/orders.dart';
import 'package:grocearia_app/products/products_category.dart';
import 'package:grocearia_app/profile/profile_screen.dart';
import 'package:grocearia_app/providers/navigation_provider.dart';
import 'package:grocearia_app/screens/home/home_screen.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    ProductsCategory(),
    MyCartScreen(),
    Orders(),
    ProfileScreen(),
  ];

  @override
  @override
  Widget build(BuildContext context) {
    final navProvider = Provider.of<NavigationProvider>(context);

    return Scaffold(
      body: IndexedStack(index: navProvider.currentIndex, children: screens),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navProvider.currentIndex,
        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          navProvider.changeIndex(index);
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Orders"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
