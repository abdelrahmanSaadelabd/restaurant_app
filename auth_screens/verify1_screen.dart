import 'package:flutter/material.dart';
import 'package:restaurant_app/auth_screens/verify2_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/build_verify_screen.dart';

class Verify1Screen extends StatelessWidget {
  static const screenRoute = '/verify_1_screen';
  const Verify1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: BuildVerifyScreen(
          num: '',
          onPress: () {
            Navigator.pushNamed(context, Verify2Screen.screenRoute);
          },
        ),
      ),
    );
  }
}
