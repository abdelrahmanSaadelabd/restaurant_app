import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/home_payment_order_screens/home_screen.dart';
import 'package:restaurant_app/home_payment_order_screens/previous_order_screen.dart';
import 'package:restaurant_app/settings_screens/profile_screen.dart';
import 'package:restaurant_app/table_reservation_scraans/booking_table_screen.dart';
import 'package:restaurant_app/table_reservation_scraans/choose_table_screen.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';

class TabsBarScreens extends StatefulWidget {
  static const screenRoute = '/tabs_bar_screen';
  const TabsBarScreens({super.key});

  @override
  State<TabsBarScreens> createState() => _TabsBarScreensState();
}

class _TabsBarScreensState extends State<TabsBarScreens> {
  int currentIndex = 0;

  void _selectedIndex(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  final List<Widget> _screens = [
    const HomeScreen(),
    const BookingTableScreen(),
    const PreviousOrderScreen(),
    const ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _screens[currentIndex],
          if (currentIndex == 1)
            Positioned(
              bottom: 0.0,
              left: 0.0,
              right: 0.0,
              child: BottomNavBar(
                widget: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyElevatedButton(
                      color: const Color.fromARGB(255, 59, 59, 70),
                      width: 250.0,
                      height: 50.0,
                      onPress: () {
                        Navigator.pushNamed(
                          context,
                          ChooseTableScreen.screenRoute,
                        );
                      },
                      text: 'Next',
                      textSize: 18.0,
                      textColor: kSecondaryColor,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: currentIndex != 1
          ? BottomNavigationBar(
              onTap: _selectedIndex,
              currentIndex: currentIndex,
              backgroundColor: kTextFieldColor,
              selectedItemColor: kSecondaryColor,
              unselectedItemColor: Colors.grey,
              selectedLabelStyle: const TextStyle(
                color: kSecondaryColor,
                fontWeight: FontWeight.w800,
              ),
              showSelectedLabels: true,
              showUnselectedLabels: false,
              type: BottomNavigationBarType.fixed,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home_outlined),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.table_bar_outlined),
                  label: "Table",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.restaurant),
                  label: "Order History",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_outline),
                  label: "Profile",
                ),
              ],
            )
          : null,
    );
  }
}
