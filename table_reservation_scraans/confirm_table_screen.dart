import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/table_reservation_scraans/success_table_screen.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/table_reservation_card1.dart';

class ConfirmTableScreen extends StatelessWidget {
  static const screenRoute = '/confirm_table_screen';

  const ConfirmTableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(row: Row()),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Text(
                'Confirm Reservation',
                style: TextStyle(
                  color: kSecondaryColor,
                  fontSize: 22.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
              columnInfo(),
              columnInfo(),
              columnInfo(),
              columnInfo(),
              columnInfo(),
              const CustomShapeWidget(
                  // shapeColor1: Colors.redAccent,
                  // circleColor1: Colors.deepOrangeAccent,
                  ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        widget: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MyElevatedButton(
              color: kTextFieldColor,
              width: 250.0,
              height: 50.0,
              onPress: () {
                Navigator.pushNamed(context, SuccessTableScreen.screenRoute);
              },
              text: 'CONFIRM RESERVATION',
              textSize: 14.0,
              textColor: kSecondaryColor,
            ),
          ],
        ),
      ),
    );
  }
}

Widget columnInfo() {
  return const Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Restaurant',
            style: TextStyle(
              color: kInputColor,
              fontSize: 14.0,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            'Pargon Restaurant, Calicut',
            style: TextStyle(
              color: kInputColor,
              fontSize: 17.0,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      Divider(),
    ],
  );
}
