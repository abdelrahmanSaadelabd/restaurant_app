import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/auth_screens/forget_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';
import 'package:restaurant_app/widgets/my_text_button.dart';

class BuildVerifyScreen extends StatelessWidget {
  final String num;
  final VoidCallback onPress;
  const BuildVerifyScreen({
    super.key,
    required this.num,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(row: Row()),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // SizedBox(height: 60.0),
              Column(
                children: [
                  const Text(
                    'Verify OTP!',
                    style: TextStyle(
                      color: kSecondaryColor,
                      fontSize: 20.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Enter the OTP that sent to +201215334896',
                        style: TextStyle(
                          color: kInputColor,
                          fontSize: 10.0,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      MyIconButton(
                        icon: FontAwesomeIcons.penClip,
                        color: kInputColor,
                        size: 10.0,
                        onPress: () {
                          Navigator.pushReplacementNamed(
                            context,
                            ForgetScreen.screenRoute,
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
              // SizedBox(height: 70.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildContainer(num),
                  const SizedBox(width: 20.0),
                  buildContainer(num),
                  const SizedBox(width: 20.0),
                  buildContainer(num),
                  const SizedBox(width: 20.0),
                  buildContainer(num),
                ],
              ),
              // SizedBox(height: 100.0),
              MyTextButton(
                onPressed: () {},
                text: 'Resend OTP',
                textSize: 12.0,
                textColor: kInputColor,
              ),
              // SizedBox(height: 100.0),
              MyElevatedButton(
                color: kAuthColor,
                width: 200.0,
                height: 50,
                onPress: onPress,
                text: 'Continue',
                textSize: 20.0,
                textColor: kSecondaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildContainer(String num) {
    return Container(
      height: 50.0,
      width: 50.0,
      decoration: BoxDecoration(
        color: kAuthColor,
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Center(
        child: Text(
          num,
          style: const TextStyle(
            color: kSecondaryColor,
            fontSize: 30.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
