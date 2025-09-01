import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/main_container.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';

class ContactScreen extends StatelessWidget {
  static const screenRoute = '/contact_screen';

  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(
        row: Text(
          'Contact us',
          style: TextStyle(
            color: kSecondaryColor,
            fontSize: 20.0,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 15.0,
            ),
            child: Column(
              children: [
                buildListTile(
                  const Icon(
                    Icons.contact_phone_outlined,
                    size: 25.0,
                    color: kSecondaryColor,
                  ),
                  const Text(
                    '01207273618',
                    style: TextStyle(
                      color: kInputColor,
                      fontSize: 18.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Text(""),
                ),
                buildListTile(
                  const Icon(
                    Icons.email_outlined,
                    size: 25.0,
                    color: kSecondaryColor,
                  ),
                  const Text(
                    'abdo.saad.abd15@gmail.com',
                    style: TextStyle(
                      color: kInputColor,
                      fontSize: 18.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Text(""),
                ),
                buildListTile(
                  const Icon(
                    Icons.location_pin,
                    size: 25.0,
                    color: kSecondaryColor,
                  ),
                  const Text(
                    'Alex, El Awayed, Khorshid',
                    style: TextStyle(
                      color: kInputColor,
                      fontSize: 18.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Text(""),
                ),
                const SizedBox(height: 30.0),
                textFieldForSetting("Name", "Enter your name"),
                const SizedBox(height: 30.0),
                textFieldForSetting("Email", "Enter your email"),
                const SizedBox(height: 30.0),
                textFieldForSetting("Message", "Enter your message"),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        widget: Center(
          child: MyElevatedButton(
            color: kTextFieldColor,
            width: 200.0,
            height: 45.0,
            onPress: () {},
            text: 'Send Message',
            textSize: 18.0,
            textColor: kSecondaryColor,
          ),
        ),
      ),
    );
  }
}
