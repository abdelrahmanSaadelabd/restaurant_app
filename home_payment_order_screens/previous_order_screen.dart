import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/tabs_screens.dart';
import 'package:restaurant_app/widgets/main_container.dart';
import 'package:restaurant_app/widgets/my_elevated_button.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';

class PreviousOrderScreen extends StatelessWidget {
  static const screenRoute = '/previous_order_screen';

  const PreviousOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        leading: MyIconButton(
          icon: Icons.chevron_left,
          size: 35.0,
          color: kSecondaryColor,
          onPress: () {
            Navigator.pushReplacementNamed(context, TabsBarScreens.screenRoute);
          },
        ),
        title: const Text(
          'Previous order',
          style: TextStyle(
            color: kSecondaryColor,
            fontSize: 23.0,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: const SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
            child: Column(
              children: [
                CustomPreviousOrder(),
                SizedBox(height: 20.0),
                CustomPreviousOrder(),
                SizedBox(height: 20.0),
                CustomPreviousOrder(),
                SizedBox(height: 20.0),
                SizedBox(height: 15.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomPreviousOrder extends StatelessWidget {
  const CustomPreviousOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return BuildCartContainer(
      height: 270.0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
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
            Row(
              children: [
                Image.asset(
                  "images/photo_5.jpg",
                  height: 80.0,
                  width: 100.0,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 10.0),
                const Column(
                  children: [
                    Text(
                      'Plain Dosa',
                      style: TextStyle(
                        color: kInputColor,
                        fontSize: 15.0,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Text(
                      'Qty: 1',
                      style: TextStyle(
                        color: kInputColor,
                        fontSize: 15.0,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 70.0),
                const Text(
                  'Price \$50',
                  style: TextStyle(
                    color: kInputColor,
                    fontSize: 15.0,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            buildListTile(
              const Icon(Icons.location_pin, color: kInputColor, size: 18.0),
              const Text(
                'new cairo 3th no 36',
                style: TextStyle(
                  color: kInputColor,
                  fontSize: 12.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const Icon(FontAwesomeIcons.pen, color: kInputColor, size: 12.0),
            ),
            myRow('Total', '\$90', 18),
            Center(
              child: MyElevatedButton(
                color: kTextFieldColor,
                width: 180.0,
                height: 45.0,
                onPress: () {},
                text: 'Order Now',
                textSize: 16.0,
                textColor: kSecondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
