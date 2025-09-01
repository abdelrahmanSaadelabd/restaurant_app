import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/home_payment_order_screens/payment_screen.dart';
import 'package:restaurant_app/widgets/bottom_nav_bar.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import '../widgets/main_container.dart';

class CartScreen extends StatelessWidget {
  static const screenRoute = '/cart_screen';
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: const CustomAppBar(
        row: Text(
          'Cart',
          style: TextStyle(
            color: kSecondaryColor,
            fontSize: 25.0,
            fontWeight: FontWeight.w500,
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
                BuildCartContainer(
                  height: 340,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15.0,
                      vertical: 10.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Order Summary',
                          style: TextStyle(
                            color: kSecondaryColor,
                            fontSize: 20.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10.0),
                        smallCon(),
                        const SizedBox(height: 10.0),
                        smallCon(),
                        const SizedBox(height: 20.0),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15.0),
                          child: myRow('Price', '\$100', 18),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 35.0),
                const SubTotalCon(),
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
                Navigator.pushNamed(context, PaymentScreen.screenRoute);
              },
              text: 'Order Now',
              textSize: 20.0,
              textColor: kSecondaryColor,
            ),
          ],
        ),
      ),
    );
  }
}
