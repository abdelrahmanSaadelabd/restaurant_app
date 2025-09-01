import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/tabs_screens.dart';
import 'package:restaurant_app/widgets/main_container.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';

class BookingDocScreen extends StatelessWidget {
  static const screenRoute = '/booking_doc_screen';
  const BookingDocScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        actions: [
          MyIconButton(
            icon: Icons.close_rounded,
            size: 23.0,
            color: kInputColor,
            onPress: () {
              Navigator.pushReplacementNamed(
                context,
                TabsBarScreens.screenRoute,
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Center(
            child: Column(
              children: [
                const Text(
                  'Payment',
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontSize: 18.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 70.0),
                Center(child: circleConfirm()),
                const SizedBox(height: 70.0),
                const Column(
                  children: [
                    Text(
                      'Your Order Successfully Booked',
                      style: TextStyle(
                        color: kInputColor,
                        fontSize: 13.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Payment Successful',
                      style: TextStyle(
                        color: kSecondaryColor,
                        fontSize: 16.0,
                        fontWeight: FontWeight.w600,
                      ),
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
}
