import 'package:flutter/material.dart';
import 'package:restaurant_app/auth_screens/login_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/build_splash.dart';

class Splash3 extends StatelessWidget {
  static const screenRoute = '/splash_screen_3';

  const Splash3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: BuildSplash(
          onPressed1: () {
            Navigator.pushNamed(context, LoginScreen.screenRoute);
          },
          onPressed2: () {
            Navigator.pushNamed(context, LoginScreen.screenRoute);
          },
          photo: 'images/logo_3.png',
          text:
              '        Track your meals, monitor your progress, and\nachieve your health goals.Stay on top of your nutrition and\n       fuel your body the right way! Lets get started!🥗💪',
        ),
      ),
    );
  }
}
