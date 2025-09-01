import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/table_reservation_scraans/choose_table_screen.dart';
import 'package:restaurant_app/widgets/main_container.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';
import 'package:restaurant_app/widgets/sec_icon_button.dart';
import 'package:restaurant_app/widgets/table_reservation_card1.dart';

class ReservationScreen extends StatelessWidget {
  static const screenRoute = '/table_reserv_screen';
  const ReservationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 280.0,
                  width: double.infinity,
                  child: Image.asset(
                    'images/table_reserv.png',
                    fit: BoxFit.cover,
                  ),
                ),
                SecIconButton(
                  onpress: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
            const SizedBox(height: 15.0),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 20.0),
              child: SizedBox(
                height: 60.0,
                width: double.infinity,
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Hello, UserName',
                        style: TextStyle(
                          color: kInputColor,
                          fontSize: 12.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Your Reservation',
                        style: TextStyle(
                          color: kSecondaryColor,
                          fontSize: 25.0,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: BuildCartContainer(
                height: 190.0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 8.0,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Pargon Restaurant, Calick',
                            style: TextStyle(
                              color: kInputColor,
                              fontSize: 15.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          MyIconButton(
                            icon: Icons.edit,
                            size: 15.0,
                            color: kInputColor,
                            onPress: () {
                              Navigator.pushNamed(
                                context,
                                ChooseTableScreen.screenRoute,
                              );
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 12.0),
                      Row(
                        children: [
                          const SizedBox(width: 5.0),
                          const CustomShapeWidget(
                              // shapeColor1: const Color.fromARGB(255, 253, 8, 8),
                              // circleColor1:
                              //     const Color.fromARGB(255, 241, 101, 101),
                              ),
                          const SizedBox(width: 20.0),
                          Container(
                            height: 100.0,
                            width: 0.4,
                            color: kInputColor,
                          ),
                          const SizedBox(width: 10.0),
                          Column(
                            spacing: 3.0,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              infoColumn('Date', kInputColor, 12.0),
                              infoColumn('Time', kInputColor, 12.0),
                              infoColumn('Seats', kInputColor, 12.0),
                              infoColumn('Table', kInputColor, 12.0),
                            ],
                          ),
                          const SizedBox(width: 30.0),
                          Column(
                            spacing: 1.0,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              infoColumn(
                                'January 2 , 2023',
                                kSecondaryColor,
                                14.0,
                              ),
                              infoColumn('7:00 AM', kSecondaryColor, 14.0),
                              infoColumn('4', kSecondaryColor, 14.0),
                              infoColumn('6', kSecondaryColor, 14.0),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 60.0),
            MyIconButton(
              icon: Icons.add_circle_outline_outlined,
              size: 35.0,
              color: kInputColor,
              onPress: () {},
            ),
          ],
        ),
      ),
    );
  }

  //
  Widget infoColumn(String title, Color color, double size) {
    return Column(
      children: [Text(title, style: TextStyle(color: color, fontSize: size))],
    );
  }
}
