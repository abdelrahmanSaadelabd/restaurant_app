import 'package:flutter/material.dart';
import 'package:restaurant_app/auth_screens/forget_screen.dart';
import 'package:restaurant_app/auth_screens/signup_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/tabs_screens.dart';
import 'package:restaurant_app/widgets/last_row.dart';
import 'package:restaurant_app/widgets/line_row.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/my_text_button.dart';
import 'package:restaurant_app/widgets/my_text_field.dart';
import 'package:restaurant_app/widgets/social_media_row.dart';

class LoginScreen extends StatelessWidget {
  static const screenRoute = 'login_screen';
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 20.0,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 80.0),
                const Text(
                  'Welcome',
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontSize: 30.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 70.0),
                const MyTextField(hitText: 'Email', icon: Icons.email_outlined),
                const SizedBox(height: 15.0),
                const MyTextField(
                  hitText: 'Password',
                  icon: Icons.lock_outline,
                  isPass: true,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    MyTextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, ForgetScreen.screenRoute);
                      },
                      text: 'Forget Password?',
                      textSize: 12.0,
                      textColor: Colors.orange,
                    ),
                  ],
                ),
                const SizedBox(height: 100.0),
                MyElevatedButton(
                  color: kAuthColor,
                  width: 200.0,
                  height: 45.0,
                  onPress: () {
                    Navigator.pushNamed(context, TabsBarScreens.screenRoute);
                  },
                  text: 'Log In',
                  textSize: 18.0,
                  textColor: kSecondaryColor,
                ),
                const SizedBox(height: 15.0),
                const LineRow(),
                const SizedBox(height: 30.0),
                const SocialMediaRow(),
                const SizedBox(height: 20.0),
                LastRow(
                  onPress: () {
                    Navigator.pushNamed(context, SignupScreen.screenRoute);
                  },
                  title: 'Sign Up',
                  text: "Don't have an account?",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
