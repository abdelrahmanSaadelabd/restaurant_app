import 'package:flutter/material.dart';
import 'package:restaurant_app/calorie_counter_screens/set_calorie_screen.dart';
import 'package:restaurant_app/calorie_counter_screens/user_intake_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/model_bottom_sheet.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';

class UserCalorieScreen extends StatelessWidget {
  static const screenRoute = '/user_calorie_screen';

  const UserCalorieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(row: Row()),
      body: const SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      "Your Calorie Intake",
                      style: TextStyle(
                        color: kSecondaryColor,
                        fontSize: 21,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 60.0),
                    CalorieCircle(
                      percentage: 0.0,
                      calori: '0/2000',
                      progressColor: Color.fromARGB(255, 54, 54, 65),
                    ),
                  ],
                ),
                ModelBottomSheet(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        widget: Padding(
          padding: const EdgeInsets.only(bottom: 10.0),
          child: Center(
            child: MyElevatedButton(
              color: const Color.fromARGB(255, 54, 54, 65),
              width: 150.0,
              height: 40.0,
              onPress: () {
                Navigator.pushNamed(context, UserIntakeScreen.screenRoute);
              },
              text: 'Next',
              textSize: 15.0,
              textColor: kSecondaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
