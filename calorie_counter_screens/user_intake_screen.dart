import 'package:flutter/material.dart';
import 'package:restaurant_app/calorie_counter_screens/set_calorie_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/settings_screens/profile_screen.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/model_bottom_sheet.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/progress_bar.dart';

class UserIntakeScreen extends StatefulWidget {
  static const screenRoute = '/user_intake_screen';

  const UserIntakeScreen({super.key});

  @override
  State<UserIntakeScreen> createState() => _UserIntakeScreenState();
}

class _UserIntakeScreenState extends State<UserIntakeScreen> {
  int dailyStatus = 3;
  List<String> daily = ['Today'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(
        row: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              'Your Dailt Status',
              style: TextStyle(
                color: kSecondaryColor,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            Icon(Icons.calculate_outlined, size: 28.0, color: kSecondaryColor),
          ],
        ),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Align(
                child: SizedBox(
                  height: 50.0,
                  width: double.infinity,
                  child: Center(
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: daily.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              dailyStatus = index;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.all(10.0),
                            child: Column(
                              children: [
                                Text(
                                  daily[index],
                                  style: TextStyle(
                                    fontSize:
                                        dailyStatus == index ? 18.0 : 12.0,
                                    fontWeight: FontWeight.bold,
                                    color: dailyStatus == index
                                        ? kSecondaryColor
                                        : kInputColor,
                                  ),
                                ),
                                Container(
                                  height: 2.0,
                                  width: 30.0,
                                  color: dailyStatus == index
                                      ? Colors.red
                                      : kPrimaryColor,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30.0),
              const CalorieCircle(
                percentage: 0.7,
                calori: '889',
                progressColor: Color.fromARGB(255, 9, 201, 108),
              ),
              const SizedBox(height: 40.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  buildProgressBar('50', 50.0, 'Protine'),
                  buildProgressBar('30', 30.0, 'Carbs'),
                  buildProgressBar('20', 20.0, 'Fat'),
                ],
              ),
              const SizedBox(height: 95.0),
              const ModelBottomSheet(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        widget: Center(
          child: MyElevatedButton(
            color: kTextFieldColor,
            width: 200.0,
            height: 45.0,
            onPress: () {
              Navigator.pushReplacementNamed(
                context,
                ProfileScreen.screenRoute,
              );
            },
            text: 'Done',
            textSize: 20.0,
            textColor: kSecondaryColor,
          ),
        ),
      ),
    );
  }
}
