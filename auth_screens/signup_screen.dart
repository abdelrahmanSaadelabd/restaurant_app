import 'package:flutter/material.dart';
import 'package:restaurant_app/auth_screens/login_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/last_row.dart';
import 'package:restaurant_app/widgets/line_row.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/my_text_field.dart';
import 'package:restaurant_app/widgets/social_media_row.dart';

class SignupScreen extends StatelessWidget {
  static const screenRoute = 'signup_screen';

  const SignupScreen({super.key});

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
                const SizedBox(height: 50.0),
                const Text(
                  'Create a new account ',
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 50.0),
                const MyTextField(
                  hitText: 'Your full name',
                  icon: Icons.person_outlined,
                ),
                const SizedBox(height: 25.0),
                const MyTextField(hitText: 'Email', icon: Icons.email_outlined),
                const SizedBox(height: 25.0),
                const MyTextField(
                  hitText: 'Phone Number',
                  icon: Icons.phone,
                  // isPass: true,
                ),
                const SizedBox(height: 25.0),
                const MyTextField(
                  hitText: 'Password',
                  icon: Icons.lock_outline,
                  isPass: true,
                ),
                const SizedBox(height: 45.0),
                MyElevatedButton(
                  color: kAuthColor,
                  width: 200.0,
                  height: 45.0,
                  onPress: () {
                    Navigator.pushNamed(context, LoginScreen.screenRoute);
                  },
                  text: 'Sign In',
                  textSize: 18.0,
                  textColor: kSecondaryColor,
                ),
                const SizedBox(height: 20.0),
                const LineRow(),
                const SizedBox(height: 20.0),
                const SocialMediaRow(),
                const SizedBox(height: 25.0),
                LastRow(
                  onPress: () {
                    Navigator.pushNamed(context, LoginScreen.screenRoute);
                  },
                  title: 'Log In',
                  text: 'Already have an account?',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
