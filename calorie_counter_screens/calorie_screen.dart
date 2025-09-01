import 'package:flutter/material.dart';
import 'package:restaurant_app/calorie_counter_screens/set_calorie_screen.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/my_form_field.dart';

class CalorieScreen extends StatefulWidget {
  static const screenRoute = '/calorie_screen';

  const CalorieScreen({super.key});

  @override
  State<CalorieScreen> createState() => _CalorieScreenState();
}

class _CalorieScreenState extends State<CalorieScreen> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  final TextEditingController _controller3 = TextEditingController();
  int? genderIndex;
  int? activitytIndex;
  int? goalIndex;

  List<String> gender = ['Male', 'Female'];
  List<String> activity = [
    'Less activity',
    'Moderate activity',
    'Very activity',
  ];
  List<String> goal = ['Lose weight', 'Moderate weight', 'Gain weight'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(
        row: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0),
          child: Row(
            children: [
              Icon(Icons.calculate, color: kSecondaryColor, size: 25.0),
              SizedBox(width: 5.0),
              Text(
                'Calorie Calculator',
                style: TextStyle(
                  color: kSecondaryColor,
                  fontSize: 20.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 15.0,
            ),
            child: Column(
              children: [
                buildTitle('Select your gender'),
                SizedBox(
                  height: 60.0,
                  width: double.infinity,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: gender.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            genderIndex = index;
                          });
                        },
                        child: Container(
                          width: 90.0,
                          margin: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            color: genderIndex == index
                                ? Colors.redAccent
                                : kTextFieldColor,
                          ),
                          child: Center(
                            child: Text(
                              gender[index],
                              style: const TextStyle(
                                color: kSecondaryColor,
                                fontSize: 17.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 15.0),
                buildTitle('How old are you ?'),
                const SizedBox(height: 15.0),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    height: 50.0,
                    width: 80,
                    child: MyFormField(controller: _controller1, text: 'age'),
                  ),
                ),
                const SizedBox(height: 15.0),
                buildTitle('How tall are you ?'),
                const SizedBox(height: 15.0),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    height: 50.0,
                    width: 80,
                    child: MyFormField(controller: _controller2, text: 'cm'),
                  ),
                ),
                const SizedBox(height: 15.0),
                buildTitle('How much do you in kg ?'),
                const SizedBox(height: 15.0),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    height: 50.0,
                    width: 80.0,
                    child: MyFormField(controller: _controller3, text: 'kg'),
                  ),
                ),
                const SizedBox(height: 15.0),
                buildTitle('how active are you on daily basic ?'),
                SizedBox(
                  height: 65.0,
                  width: double.infinity,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: activity.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            activitytIndex = index;
                          });
                        },
                        child: Container(
                          width: 95.0,
                          margin: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            color: activitytIndex == index
                                ? Colors.redAccent
                                : kTextFieldColor,
                          ),
                          child: Center(
                            child: Align(
                              child: Text(
                                activity[index],
                                style: const TextStyle(
                                  color: kSecondaryColor,
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 15.0),
                buildTitle('Goal in maintaining your weight ?'),
                SizedBox(
                  height: 65.0,
                  width: double.infinity,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: goal.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            goalIndex = index;
                          });
                        },
                        child: Container(
                          width: 95.0,
                          margin: const EdgeInsets.all(10.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            color: goalIndex == index
                                ? Colors.redAccent
                                : kTextFieldColor,
                          ),
                          child: Center(
                            child: Text(
                              goal[index],
                              style: const TextStyle(
                                color: kSecondaryColor,
                                fontSize: 14.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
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
            color: const Color.fromARGB(255, 59, 59, 71),
            width: 200.0,
            height: 50.0,
            onPress: () {
              Navigator.pushNamed(context, SetCalorieScreen.screenRoute);
            },
            text: 'CALCULATE CALORIE',
            textSize: 14.0,
            textColor: kSecondaryColor,
          ),
        ),
      ),
    );
  }

  Align buildTitle(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(color: kSecondaryColor, fontSize: 15.0),
      ),
    );
  }
}
