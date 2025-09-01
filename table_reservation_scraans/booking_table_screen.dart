import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/tabs_screens.dart';
import 'package:restaurant_app/widgets/add_and_remove.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';
import 'package:restaurant_app/widgets/sec_icon_button.dart';

class BookingTableScreen extends StatefulWidget {
  static const screenRoute = '/booking_table_screen';
  const BookingTableScreen({super.key});

  @override
  State<BookingTableScreen> createState() => _BookingTableScreenState();
}

class _BookingTableScreenState extends State<BookingTableScreen> {
  int? selectedDateIndex;
  int? selectedTimeIndex;

  List<String> dates = ["2", "3", "4", "5", "6", "7", "8", "9"];
  List<String> days = ["Tue", "Wed", "Thu", "Fri", "Sat", "Sun", "Mon", "Tue"];
  List<String> times = ["6:30AM", "7:00AM", "7:30AM", "8:00AM"];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    'images/table_reserv.png',
                    height: 200.0,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 10.0),
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 15.0,
                      vertical: 15.0,
                    ),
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
                            'Reserve A Table \nAt Pargon',
                            style: TextStyle(
                              color: kSecondaryColor,
                              fontSize: 21.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Column(
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'Jan 2 - 8',
                              style: TextStyle(
                                color: kInputColor,
                                fontSize: 11.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Select The Date For Reservation',
                              style: TextStyle(
                                color: kInputColor,
                                fontSize: 13.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            MyIconButton(
                              icon: FontAwesomeIcons.handPointer,
                              size: 15.0,
                              color: kInputColor,
                              onPress: () {},
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 70.0,
                          width: double.infinity,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: dates.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedDateIndex = index;
                                  });
                                },
                                child: Container(
                                  width: 45.0,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.0),
                                    color: selectedDateIndex == index
                                        ? Colors.redAccent
                                        : kTextFieldColor,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        dates[index],
                                        style: const TextStyle(
                                          color: kSecondaryColor,
                                          fontSize: 18.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        days[index],
                                        style: const TextStyle(
                                          color: kSecondaryColor,
                                          fontSize: 13.0,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20.0),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Choose A Time For Reservation',
                            style: TextStyle(
                              color: kInputColor,
                              fontSize: 13.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 70.0,
                          width: double.infinity,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: times.length,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedTimeIndex = index;
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.all(10.0),
                                  width: 90.0,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.0),
                                    color: selectedTimeIndex == index
                                        ? Colors.redAccent
                                        : kTextFieldColor,
                                  ),
                                  child: Center(
                                    child: Text(
                                      times[index],
                                      style: const TextStyle(
                                        color: kSecondaryColor,
                                        fontSize: 18.0,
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
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Number Of People',
                            style: TextStyle(
                              color: kInputColor,
                              fontSize: 13.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const AddAndRemove(),
                      ],
                    ),
                  ),
                ],
              ),
              SecIconButton(
                onpress: () {
                  Navigator.pushReplacementNamed(
                    context,
                    TabsBarScreens.screenRoute,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
