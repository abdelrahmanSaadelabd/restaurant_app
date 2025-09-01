import 'package:flutter/material.dart';
import 'package:restaurant_app/auth_screens/change_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/build_verify_screen.dart';

class Verify2Screen extends StatelessWidget {
  static const screenRoute = '/verify_2_screen';

  const Verify2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: BuildVerifyScreen(
          num: '8',
          onPress: () {
            Navigator.pushNamed(context, ChangeScreen.screenRoute);
          },
        ),
      ),
    );
  }
}
