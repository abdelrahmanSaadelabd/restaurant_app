import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/home_payment_order_screens/booking_doc_screen.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/main_container.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';

class CardScreen extends StatelessWidget {
  static const screenRoute = '/card_screen';

  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(
        row: Text(
          "Billing",
          style: TextStyle(
            color: kSecondaryColor,
            fontSize: 22.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 20.0,
            ),
            child: Column(
              children: [
                const PayMentContainer(),
                const SizedBox(height: 25.0),
                discountButton(),
                const SizedBox(height: 25.0),
                const SubTotalCon(),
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
              color: kTextFieldColor,
              width: 200.0,
              height: 45.0,
              onPress: () {
                Navigator.pushNamed(context, BookingDocScreen.screenRoute);
              },
              text: 'Place Order',
              textSize: 20.0,
              textColor: kSecondaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
