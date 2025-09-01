import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:restaurant_app/calorie_counter_screens/user_calorie_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';

class SetCalorieScreen extends StatelessWidget {
  static const screenRoute = '/set_calorie_screen';

  const SetCalorieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(row: Text("")),
      body: const SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
            child: Column(
              children: [
                Text(
                  "Your Calorie Intake",
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontSize: 21,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 40.0),
                CalorieCircle(
                  percentage: 0.0,
                  calori: '2000',
                  progressColor: Color.fromARGB(255, 54, 54, 65),
                ),
                SizedBox(height: 40.0),
                Text(
                  "This Is Your Required Intake Of",
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "Calories Per Day",
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        widget: Center(
          child: MyElevatedButton(
            color: const Color.fromARGB(255, 54, 54, 65),
            width: 300.0,
            height: 50.0,
            onPress: () {
              Navigator.pushNamed(context, UserCalorieScreen.screenRoute);
            },
            text: 'SET',
            textSize: 17.0,
            textColor: kSecondaryColor,
          ),
        ),
      ),
    );
  }
}

class CalorieCircle extends StatelessWidget {
  final double percentage;
  final String calori;
  final Color progressColor;
  const CalorieCircle({
    super.key,
    required this.percentage,
    required this.calori,
    required this.progressColor,
  });

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: 110.0,
      lineWidth: 33.0,
      percent: percentage,
      center: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "REMAINING",
            style: TextStyle(
              color: kSecondaryColor,
              fontSize: 14,
            ),
          ),
          Text(
            calori,
            style: const TextStyle(
              color: kSecondaryColor,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            "CAL",
            style: TextStyle(
              color: kSecondaryColor,
              fontSize: 12,
            ),
          ),
        ],
      ),
      backgroundColor: const Color.fromARGB(255, 52, 52, 63),
      progressColor: progressColor,
    );
  }
}
