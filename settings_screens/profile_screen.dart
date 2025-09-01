import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/auth_screens/login_screen.dart';
import 'package:restaurant_app/calorie_counter_screens/calorie_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/settings_screens/add_card_screen.dart';
import 'package:restaurant_app/settings_screens/contact_screen.dart';
import 'package:restaurant_app/settings_screens/favorites_screen.dart';
import 'package:restaurant_app/settings_screens/reservation_screen.dart';
import 'package:restaurant_app/tabs_screens.dart';
import 'package:restaurant_app/widgets/main_container.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';
import 'package:restaurant_app/widgets/my_text_button.dart';

class ProfileScreen extends StatelessWidget {
  static const screenRoute = '/profile_screen';

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        leading: MyIconButton(
          icon: Icons.chevron_left,
          size: 35.0,
          color: kSecondaryColor,
          onPress: () {
            Navigator.pushReplacementNamed(context, TabsBarScreens.screenRoute);
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 30.0,
            ),
            child: Column(
              children: [
                const SizedBox(height: 20.0),
                const CircleAvatar(
                  radius: 33.0,
                  backgroundImage: AssetImage('images/abdo.jpg'),
                ),
                const SizedBox(height: 5.0),
                const Text(
                  'abdelrhamn saad',
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontSize: 17.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                contactRow('01207273618', Icons.mobile_friendly),
                contactRow('abdo.saad.abd15@gmail.com', Icons.mail_outline),
                const SizedBox(height: 35.0),
                settingButton(
                  () {
                    Navigator.pushNamed(context, ContactScreen.screenRoute);
                  },
                  Icons.phone,
                  'Contact us',
                ),
                const SizedBox(height: 20.0),
                settingButton(
                  () {
                    Navigator.pushNamed(context, FavoritesScreen.screenRoute);
                  },
                  FontAwesomeIcons.heart,
                  'Favorites',
                ),
                const SizedBox(height: 20.0),
                settingButton(
                  () {
                    Navigator.pushNamed(context, ReservationScreen.screenRoute);
                  },
                  Icons.table_bar_outlined,
                  'Table Reservation',
                ),
                const SizedBox(height: 20.0),
                settingButton(
                  () {
                    Navigator.pushNamed(context, CalorieScreen.screenRoute);
                  },
                  Icons.calculate_outlined,
                  'Calorie Counter',
                ),
                const SizedBox(height: 20.0),
                settingButton(
                  () {
                    Navigator.pushNamed(context, AddCardScreen.screenRoute);
                  },
                  Icons.payment_outlined,
                  'Payment',
                ),
                const SizedBox(height: 20.0),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyTextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, LoginScreen.screenRoute);
                      },
                      text: 'Log out',
                      textSize: 16.0,
                      textColor: kInputColor,
                    ),
                    MyIconButton(
                      icon: Icons.logout_rounded,
                      size: 20.0,
                      color: kInputColor,
                      onPress: () {
                        Navigator.pushNamed(context, LoginScreen.screenRoute);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // row for contact
  Widget contactRow(String text, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: const TextStyle(
            color: kInputColor,
            fontSize: 12.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 5.0),
        Icon(icon, color: kInputColor, size: 15.0),
      ],
    );
  }
}
