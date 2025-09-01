import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/home_payment_order_screens/cart_screen.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/build_menu_browse.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/my_text_field.dart';

class MenuBrowseScreen extends StatelessWidget {
  static const screenRoute = '/menu_browse_screen';
  const MenuBrowseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(
        row: Row(
          children: [
            Text(
              'Breakfast',
              style: TextStyle(
                color: kSecondaryColor,
                fontSize: 20.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 5.0,
            ),
            child: Column(
              children: [
                const MyTextField(
                  hitText: 'Search for food!',
                  icon: Icons.search,
                ),
                const SizedBox(height: 20.0),
                BuildMenuBrowse(sizedB: 25.0, function: () {}),
                const SizedBox(height: 20.0),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        widget: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyElevatedButton(
              color: const Color.fromARGB(255, 46, 46, 56),
              width: 200.0,
              height: 50.0,
              onPress: () {
                Navigator.pushNamed(context, CartScreen.screenRoute);
              },
              text: 'Go to card',
              textSize: 18.0,
              textColor: kSecondaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
