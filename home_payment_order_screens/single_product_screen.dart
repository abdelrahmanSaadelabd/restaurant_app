import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/home_payment_order_screens/cart_screen.dart';
import 'package:restaurant_app/tabs_screens.dart';
import 'package:restaurant_app/widgets/add_and_remove.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';

class SingleProductScreen extends StatelessWidget {
  static const screenRoute = '/single_product_screen';

  const SingleProductScreen({super.key});

  Widget childForRow(String rate, String text) {
    return Container(
      height: 80.0,
      width: 50.0,
      decoration: BoxDecoration(
        color: kTextFieldColor,
        borderRadius: BorderRadius.circular(30.0),
      ),
      child: Column(
        spacing: 8.0,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            rate,
            style: const TextStyle(
              color: kSecondaryColor,
              fontSize: 14.0,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            text,
            style: const TextStyle(
              color: kSecondaryColor,
              fontSize: 13.0,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Image.asset(
                    'images/photo_10.jpg',
                    height: 300.0,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10.0,
                      horizontal: 5.0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyIconButton(
                          icon: Icons.chevron_left_outlined,
                          size: 30.0,
                          color: kPrimaryColor,
                          onPress: () {
                            Navigator.popAndPushNamed(
                              context,
                              TabsBarScreens.screenRoute,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    left: 0.0,
                    right: 0.0,
                    top: 283.0,
                    child: Container(
                      height: 450.0,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: kPrimaryColor,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(25.0),
                          topRight: Radius.circular(25.0),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 20.0,
                          horizontal: 10.0,
                        ),
                        child: Column(
                          children: [
                            const SizedBox(height: 15.0),
                            const Text(
                              'Plain Dosa',
                              style: TextStyle(
                                color: kSecondaryColor,
                                fontSize: 18.0,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 15.0),
                            const Row(
                              spacing: 3.0,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.yellow,
                                  size: 18.0,
                                ),
                                Icon(
                                  Icons.star,
                                  color: Colors.yellow,
                                  size: 18.0,
                                ),
                                Icon(
                                  Icons.star,
                                  color: Colors.yellow,
                                  size: 18.0,
                                ),
                                Icon(
                                  Icons.star,
                                  color: Colors.yellow,
                                  size: 18.0,
                                ),
                                Icon(
                                  Icons.star,
                                  color: Colors.yellow,
                                  size: 18.0,
                                ),
                                SizedBox(width: 3.0),
                                Text(
                                  '4.7',
                                  style: TextStyle(
                                    color: kSecondaryColor,
                                    fontSize: 13.0,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30.0),
                            const Row(
                              spacing: 5.0,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.electric_bolt,
                                  color: kSecondaryColor,
                                  size: 25.0,
                                ),
                                Text(
                                  '180',
                                  style: TextStyle(
                                    color: kSecondaryColor,
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30.0),
                            const Text(
                              "A 200g grilled chicken breast marinated with herbs,\ngarlic, olive oil, and lemon juice, served with buttered\nbasmati rice or garlic mashed potatoes, steamed\nbroccoli, carrots, and green beans",
                              style: TextStyle(
                                color: kSecondaryColor,
                                fontSize: 13.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                childForRow('4.7', 'Carbo'),
                                childForRow('300', 'gms'),
                                childForRow('1.3', 'Fat'),
                                childForRow('2.3', 'Protine'),
                              ],
                            ),
                            const SizedBox(height: 20.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        widget: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const AddAndRemove(),
              Row(
                children: [
                  MyElevatedButton(
                    color: const Color.fromARGB(255, 46, 46, 56),
                    width: 120.0,
                    height: 40.0,
                    onPress: () {
                      Navigator.pushNamed(context, CartScreen.screenRoute);
                    },
                    text: 'Next',
                    textSize: 17.0,
                    textColor: kSecondaryColor,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
