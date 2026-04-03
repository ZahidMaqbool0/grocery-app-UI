import 'package:flutter/material.dart';
import 'package:grocearia_app/bottom_navigationbar/main_screen.dart';
import 'package:grocearia_app/providers/ai_provider.dart';
import 'package:grocearia_app/providers/card_provider.dart';
import 'package:grocearia_app/providers/cart_provider.dart';
import 'package:grocearia_app/providers/filter_provider.dart';
import 'package:grocearia_app/providers/home_provider.dart';
import 'package:grocearia_app/providers/navigation_provider.dart';
import 'package:grocearia_app/providers/notification_provider.dart';
import 'package:grocearia_app/providers/onboarding_providers.dart';
import 'package:grocearia_app/providers/order_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => OnboardingProviders()),
        ChangeNotifierProvider(create: (context) => CardProvider()),
        ChangeNotifierProvider(create: (context) => HomeProvider()),
        ChangeNotifierProvider(create: (context) => FilterProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => AiProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Color(0xff1A4B3C))),
      //home: const SplashScreen(),
      home: MainScreen(),
    );
  }
}
