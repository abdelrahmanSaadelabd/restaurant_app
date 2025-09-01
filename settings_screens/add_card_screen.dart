import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/settings_screens/profile_screen.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/main_container.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';

class AddCardScreen extends StatelessWidget {
  static const screenRoute = '/add_card_screen';

  const AddCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(
        row: Text(
          "Add Card",
          style: TextStyle(
            color: kSecondaryColor,
            fontSize: 19.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 20.0),
          child: Column(
            children: [
              textFieldForSetting('Card Holder Name', 'Enter your name'),
              const SizedBox(height: 30.0),
              textFieldForSetting('Card Number', 'Enter your card number'),
              const SizedBox(height: 30.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 130.0,
                    child: textFieldForSetting('Expire date', ''),
                  ),
                  SizedBox(width: 130.0, child: textFieldForSetting('CVV', '')),
                ],
              ),
              const SizedBox(height: 50.0),
              MyElevatedButton(
                color: kAuthColor,
                width: 300.0,
                height: 45.0,
                onPress: () {
                  Navigator.pushReplacementNamed(
                    context,
                    ProfileScreen.screenRoute,
                  );
                },
                text: 'Add Card',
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
