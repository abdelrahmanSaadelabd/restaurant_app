import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/table_reservation_scraans/confirm_table_screen.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/main_container.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/table_reservation_card1.dart';
import 'package:restaurant_app/widgets/table_reservation_card2.dart';

class ChooseTableScreen extends StatefulWidget {
  static const screenRoute = '/choose_table_screen';

  const ChooseTableScreen({super.key});

  @override
  State<ChooseTableScreen> createState() => _ChooseTableScreenState();
}

class _ChooseTableScreenState extends State<ChooseTableScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(row: Row()),
      body: const SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 25.0),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Now It's Time To Choose \nYour Table",
                    style: TextStyle(
                      color: kSecondaryColor,
                      fontSize: 20.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 20.0),
                BuildCartContainer(
                  height: 650,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 25.0,
                    ),
                    child: Wrap(
                      spacing: 50.0,
                      runSpacing: 50.0,
                      alignment: WrapAlignment.center,
                      children: [
                        CustomShapeWidget(),
                        CustomShapeWidget(),
                        CustomShapeWidget(),
                        CustomShapeWidget(),
                        CustomShapeWidget(),
                        CustomShapeWidget(),
                        CustomShape2Widget(),
                        CustomShape2Widget(),
                        CustomShape2Widget(),
                        CustomShape2Widget(),
                        CustomShape2Widget(),
                        CustomShape2Widget(),
                      ],
                    ),
                  ),
                ),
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
              color: const Color.fromARGB(255, 59, 59, 70),
              width: 250.0,
              height: 50.0,
              onPress: () {
                Navigator.pushNamed(context, ConfirmTableScreen.screenRoute);
              },
              text: 'Next',
              textSize: 18.0,
              textColor: kSecondaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
