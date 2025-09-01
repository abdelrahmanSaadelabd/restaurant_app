import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/home_payment_order_screens/card_screen.dart';
import 'package:restaurant_app/settings_screens/add_card_screen.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/main_container.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';

class PaymentScreen extends StatelessWidget {
  static const screenRoute = '/payment_screen';

  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(
        row: Text(
          "Payment",
          style: TextStyle(
            color: kSecondaryColor,
            fontSize: 22.0,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 20.0,
            ),
            child: Column(
              children: [
                const PayMentContainer(),
                const SizedBox(height: 25.0),
                discountButton(),
                const SizedBox(height: 30.0),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Credit & Debit Cards",
                    style: TextStyle(
                      color: kSecondaryColor,
                      fontSize: 18.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 15.0),
                BuildCartContainer(
                  height: 200.0,
                  child: Column(
                    children: [
                      buildListTile(
                        const Icon(Icons.credit_card, color: Colors.blue),
                        const Text(
                          'Axis Bank **** **** **** **11',
                          style: TextStyle(color: kInputColor, fontSize: 15.0),
                        ),
                        const Icon(Icons.circle, color: Colors.red),
                      ),
                      buildListTile(
                        const Icon(
                          FontAwesomeIcons.ccVisa,
                          color: Colors.lightGreen,
                        ),
                        const Text(
                          'Bxis Bank **** **** **** **11',
                          style: TextStyle(color: kInputColor, fontSize: 15.0),
                        ),
                        const Text(''),
                      ),
                      const Divider(color: kInputColor),
                      buildListTile(
                        MyIconButton(
                          icon: Icons.add_circle_outline,
                          size: 25.0,
                          color: kInputColor,
                          onPress: () {
                            Navigator.pushNamed(
                              context,
                              AddCardScreen.screenRoute,
                            );
                          },
                        ),
                        const Text(
                          'Add New Card',
                          style: TextStyle(
                            color: kInputColor,
                            fontSize: 17.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Text(""),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20.0),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "More Payment Options",
                    style: TextStyle(
                      color: kSecondaryColor,
                      fontSize: 18.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                buildListTile(
                  const Icon(
                    FontAwesomeIcons.paypal,
                    size: 20.0,
                    color: Colors.blueAccent,
                  ),
                  const Text(
                    'Insta Pay',
                    style: TextStyle(
                      color: kSecondaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 17.0,
                    ),
                  ),
                  MyIconButton(
                    onPress: () {},
                    size: 20.0,
                    color: kInputColor,
                    icon: FontAwesomeIcons.circle,
                  ),
                ),
                buildListTile(
                  const Icon(
                    FontAwesomeIcons.ccApplePay,
                    size: 20.0,
                    color: kInputColor,
                  ),
                  const Text(
                    'Apple Pay',
                    style: TextStyle(
                      color: kSecondaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 17.0,
                    ),
                  ),
                  MyIconButton(
                    onPress: () {},
                    size: 20.0,
                    color: kInputColor,
                    icon: FontAwesomeIcons.circle,
                  ),
                ),
                buildListTile(
                  const Icon(
                    FontAwesomeIcons.googlePay,
                    size: 20.0,
                    color: Colors.green,
                  ),
                  const Text(
                    'Google Pay',
                    style: TextStyle(
                      color: kSecondaryColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 17.0,
                    ),
                  ),
                  MyIconButton(
                    onPress: () {},
                    size: 20.0,
                    color: kInputColor,
                    icon: FontAwesomeIcons.circle,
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
              color: kTextFieldColor,
              width: 200.0,
              height: 45.0,
              onPress: () {
                Navigator.pushNamed(context, CardScreen.screenRoute);
              },
              text: 'Proceed to pay',
              textSize: 20.0,
              textColor: kSecondaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
