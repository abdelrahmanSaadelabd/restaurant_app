import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/auth_screens/need_help_screen.dart';
import 'package:restaurant_app/auth_screens/verify1_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';
import 'package:restaurant_app/widgets/my_text_button.dart';

class ForgetScreen extends StatelessWidget {
  static const screenRoute = '/forget_screen';
  const ForgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(
        row: Text(
          'Password recovery',
          style: TextStyle(
            color: kSecondaryColor,
            fontSize: 20.0,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 30.0),
          child: Column(
            children: [
              const SizedBox(height: 30.0),
              TextField(
                keyboardType: TextInputType.number,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(10),
                  FilteringTextInputFormatter.digitsOnly,
                ],
                cursorColor: kSecondaryColor,
                style: const TextStyle(color: kSecondaryColor),
                decoration: InputDecoration(
                  prefixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MyIconButton(
                        icon: FontAwesomeIcons.chevronDown,
                        size: 15.0,
                        color: kInputColor,
                        onPress: () {},
                      ),
                      const Text(
                        '+20',
                        style: TextStyle(color: kInputColor, fontSize: 15.0),
                      ),
                      const SizedBox(width: 8.0),
                      Container(height: 45.0, width: 0.5, color: kInputColor),
                      const SizedBox(width: 20.0),
                    ],
                  ),
                  hintText: "Mobile number",
                  hintStyle: const TextStyle(
                    color: kInputColor,
                    fontSize: 15.0,
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: const BorderSide(color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(height: 8.0),
              MyTextButton(
                onPressed: () {
                  Navigator.pushNamed(context, NeedHelpScreen.screenRoute);
                },
                text: 'Need Help?',
                textSize: 15.0,
                textColor: Colors.grey,
              ),
              const SizedBox(height: 15.0),
              MyElevatedButton(
                color: kAuthColor,
                width: 200.0,
                height: 45.0,
                onPress: () {
                  Navigator.pushNamed(context, Verify1Screen.screenRoute);
                },
                text: 'Continue',
                textSize: 17.0,
                textColor: kSecondaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
