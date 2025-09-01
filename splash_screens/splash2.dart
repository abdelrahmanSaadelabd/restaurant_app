import 'package:flutter/material.dart';
import 'package:restaurant_app/auth_screens/login_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/splash_screens/splash3.dart';
import 'package:restaurant_app/widgets/build_splash.dart';

class Splash2 extends StatelessWidget {
  static const screenRoute = '/splash_screen_2';

  const Splash2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: BuildSplash(
          onPressed1: () {
            Navigator.pushNamed(context, LoginScreen.screenRoute);
          },
          photo: 'images/logo_2.png',
          text:
              'Reserve your spot at your favorite restaurants in just\na few taps. Skip the wait and savor every moment, your\ntable is ready when you are! Lets reserve your\nperfect dining experience! 🍽️✨',
          onPressed2: () {
            Navigator.pushNamed(context, Splash3.screenRoute);
          },
        ),
      ),
    );
  }
}
