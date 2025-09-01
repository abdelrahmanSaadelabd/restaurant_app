import 'package:flutter/material.dart';
import 'package:restaurant_app/auth_screens/login_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/my_text_field.dart';

class ChangeScreen extends StatelessWidget {
  static const screenRoute = '/change_screen';
  const ChangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(backgroundColor: kPrimaryColor, title: const Text('')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            children: [
              const Text(
                'Reset Password',
                style: TextStyle(
                  color: kSecondaryColor,
                  fontSize: 20.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 30.0),
              const MyTextField(
                hitText: 'Password',
                icon: Icons.lock_outline,
                isPass: true,
              ),
              const SizedBox(height: 15.0),
              const MyTextField(
                hitText: 'Confirm Password',
                icon: Icons.lock_outline,
                isPass: true,
              ),
              const SizedBox(height: 30.0),
              MyElevatedButton(
                color: kAuthColor,
                width: 200.0,
                height: 45.0,
                onPress: () {
                  Navigator.pushNamed(context, LoginScreen.screenRoute);
                },
                text: 'Save',
                textSize: 18.0,
                textColor: kSecondaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
