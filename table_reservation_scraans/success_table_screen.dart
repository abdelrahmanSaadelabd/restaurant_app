import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/tabs_screens.dart';
import 'package:restaurant_app/widgets/main_container.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';

class SuccessTableScreen extends StatelessWidget {
  static const screenRoute = '/success_table_screen';

  const SuccessTableScreen({super.key});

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
            color: kSecondaryColor,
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
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const Column(
                  children: [
                    Text(
                      'Success',
                      style: TextStyle(
                        color: kSecondaryColor,
                        fontSize: 22.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      'Your Table Is Reserved ',
                      style: TextStyle(
                        color: kInputColor,
                        fontSize: 13.0,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                circleConfirm(),
                const Text(
                  'NOTE: Reservation is only for 1 hour !',
                  style: TextStyle(
                    color: kInputColor,
                    fontSize: 13.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
