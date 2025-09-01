import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/constants.dart';

// main container
class BuildCartContainer extends StatelessWidget {
  final double height;
  final Widget child;
  const BuildCartContainer({
    super.key,
    required this.height,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: kAuthColor,
        borderRadius: BorderRadius.circular(25.0),
      ),
      child: child,
    );
  }
}

// small container inside container
Container smallCon() {
  return Container(
    height: 110.0,
    width: double.infinity,
    decoration: BoxDecoration(
      color: kAuthColor,
      borderRadius: BorderRadius.circular(20.0),
      border: Border.all(width: 2.5, color: kPrimaryColor),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset(
            "images/photo_5.jpg",
            height: 80.0,
            width: 100.0,
            fit: BoxFit.cover,
          ),
          const SizedBox(width: 10.0),
          const Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                'Price: 50',
                style: TextStyle(
                  color: kInputColor,
                  fontSize: 15.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const SizedBox(width: 30.0),
          const Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.add_circle_outline, size: 20.0, color: kInputColor),
              Text(
                '1',
                style: TextStyle(
                  color: kSecondaryColor,
                  fontSize: 20.0,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Icon(Icons.remove_circle_outline, size: 20.0, color: kInputColor),
            ],
          ),
        ],
      ),
    ),
  );
}

// Text Row
Row myRow(String text, String price, double size) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        text,
        style: TextStyle(
          color: kSecondaryColor,
          fontSize: size,
          fontWeight: FontWeight.w600,
        ),
      ),
      Text(
        price,
        style: TextStyle(
          color: kSecondaryColor,
          fontSize: size,
          fontWeight: FontWeight.w600,
        ),
      ),
    ],
  );
}

// PayMentContainer
class PayMentContainer extends StatelessWidget {
  const PayMentContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return BuildCartContainer(
      height: 200.0,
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
            const SizedBox(height: 20.0),
            myRow('Price', '\$90', 18),
          ],
        ),
      ),
    );
  }
}

// discount button
ElevatedButton discountButton() {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(backgroundColor: kAuthColor),
    onPressed: () {},
    child: buildListTile(
      const Icon(FontAwesomeIcons.gift, size: 25.0, color: Colors.redAccent),
      const Text(
        'Discount Code',
        style: TextStyle(
          color: kSecondaryColor,
          fontWeight: FontWeight.w600,
          fontSize: 17.0,
        ),
      ),
      const Icon(
        FontAwesomeIcons.chevronRight,
        size: 20.0,
        color: kSecondaryColor,
      ),
    ),
  );
}

// build list tile
ListTile buildListTile(Widget child1, Widget child2, Widget child3) {
  return ListTile(leading: child1, title: child2, trailing: child3);
}

// subtotal container
class SubTotalCon extends StatelessWidget {
  const SubTotalCon({super.key});

  @override
  Widget build(BuildContext context) {
    return BuildCartContainer(
      height: 200.0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
        child: Column(
          children: [
            myRow('SubTotal', '\$100', 18),
            const SizedBox(height: 15.0),
            myRow('tax', '\$20', 15),
            const SizedBox(height: 15.0),
            myRow('Services', '\$20', 15),
            const SizedBox(height: 15.0),
            const Divider(color: kInputColor),
            const SizedBox(height: 15.0),
            myRow('Total', '\$140', 18),
          ],
        ),
      ),
    );
  }
}

// elevated button for settings
Widget settingButton(VoidCallback onPressed, IconData icon, String text) {
  return ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: kAuthColor,
      padding: const EdgeInsets.all(0.0),
    ),
    onPressed: onPressed,
    child: buildListTile(
      Icon(icon, size: 25.0, color: kSecondaryColor),
      Text(
        text,
        style: const TextStyle(
          color: kSecondaryColor,
          fontSize: 18.0,
          fontWeight: FontWeight.w600,
        ),
      ),
      const Text(''),
    ),
  );
}

// text fied for setting
TextField textFieldForSetting(String lable, String hintText) {
  return TextField(
    keyboardType: TextInputType.emailAddress,
    decoration: InputDecoration(
      filled: true,
      fillColor: kTextFieldColor,
      labelText: lable,
      labelStyle: const TextStyle(
        color: kSecondaryColor,
        fontSize: 20.0,
        fontWeight: FontWeight.w700,
      ),
      hintText: hintText,
      hintStyle: const TextStyle(
        color: kInputColor,
        fontSize: 14.0,
        fontWeight: FontWeight.w500,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 20.0,
        vertical: 15.0,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(25.0),
        borderSide: BorderSide.none,
      ),
    ),
  );
}

// circle confirm container
Container circleConfirm() {
  return Container(
    height: 185.0,
    width: 182.0,
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.fromARGB(255, 109, 247, 181),
          Color.fromARGB(255, 60, 138, 63),
        ],
      ),
      shape: BoxShape.circle,
    ),
    child: const Icon(
      FontAwesomeIcons.check,
      color: kSecondaryColor,
      size: 100.0,
    ),
  );
}
