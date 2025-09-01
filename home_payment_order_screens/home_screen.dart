import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/home_payment_order_screens/menu_browse_screen.dart';
import 'package:restaurant_app/home_payment_order_screens/single_product_screen.dart';
import 'package:restaurant_app/settings_screens/profile_screen.dart';
import 'package:restaurant_app/widgets/build_menu_browse.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';
import 'package:restaurant_app/widgets/my_text_button.dart';
import 'package:restaurant_app/widgets/my_text_field.dart';

class HomeScreen extends StatefulWidget {
  static const screenRoute = '/home_screen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int buttonIndex = 1;
  List<String> imagesOne = [
    'images/photo_1.jpg',
    'images/photo_7.png',
    'images/photo_8.png',
  ];

  List<String> textButton = ['Break fast', 'Launch', 'Dinner', 'Healthy'];

  List<Map<String, String>> imagesFour = [
    {'photo': 'images/photo_4.jpg', 'title': "Break fast"},
    {'photo': 'images/photo_4.jpg', 'title': "Launch"},
    {'photo': 'images/photo_4.jpg', 'title': "Dinner"},
    {'photo': 'images/photo_4.jpg', 'title': "Healthy"},
  ];

  List<String> finalImages = [
    'images/photo_6.jpg',
    'images/photo_5.jpg',
    'images/photo_3.jpg',
  ];

  Container buildContainer(double size, Color color) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(50.0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 10.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            setState(() {
                              Navigator.pushNamed(
                                context,
                                ProfileScreen.screenRoute,
                              );
                            });
                          },
                          child: const CircleAvatar(
                            radius: 20.0,
                            backgroundImage: AssetImage('images/abdo.jpg'),
                          ),
                        ),
                        const SizedBox(width: 10.0),
                        const Text(
                          'abdo, Alx city',
                          style: TextStyle(
                            color: kSecondaryColor,
                            fontSize: 14.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10.0),
                const MyTextField(
                  hitText: "What are you looking for..",
                  icon: Icons.search,
                ),
                const SizedBox(height: 20.0),
                SizedBox(
                  height: 165.0,
                  width: double.infinity,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: imagesOne.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 20.0),
                    itemBuilder: (context, index) {
                      return Container(
                        width: 270.0,
                        decoration: BoxDecoration(
                          color: kInputColor,
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15.0),
                          child: Image.asset(
                            imagesOne[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 15.0),
                Row(
                  spacing: 5.0,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildContainer(8.0, kSecondaryColor),
                    buildContainer(5.0, kInputColor),
                    buildContainer(5.0, kInputColor),
                    buildContainer(5.0, kInputColor),
                  ],
                ),
                const SizedBox(height: 25.0),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          'MENU',
                          style: TextStyle(
                            color: kInputColor,
                            fontSize: 12.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'SORT BY',
                          style: TextStyle(
                            color: kInputColor,
                            fontSize: 12.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Icon(Icons.unfold_more, color: kInputColor, size: 20.0),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 15.0),
                SizedBox(
                  height: 70.0,
                  width: double.infinity,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 20.0),
                    itemCount: textButton.length,
                    itemBuilder: (ctx, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            buttonIndex = index;
                          });
                        },
                        child: Column(
                          children: [
                            MyTextButton(
                              onPressed: () {},
                              text: textButton[index],
                              textSize: 14.0,
                              textColor: buttonIndex == index
                                  ? kSecondaryColor
                                  : kInputColor,
                            ),
                            buttonIndex == index
                                ? Container(
                                    height: 3.0,
                                    width: 50.0,
                                    color: Colors.red,
                                  )
                                : const SizedBox(height: 3.0, width: 50.0),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 15.0),
                SizedBox(
                  height: 212.0,
                  width: double.infinity,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: 3,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 15.0),
                    itemBuilder: (ctx, index) {
                      return Container(
                        width: 160.0,
                        decoration: BoxDecoration(
                          color: kAuthColor,
                          borderRadius: BorderRadius.circular(15.0),
                        ),
                        child: InkWell(
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              SingleProductScreen.screenRoute,
                            );
                          },
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(15.0),
                                  topRight: Radius.circular(15.0),
                                ),
                                child: Image.asset(
                                  'images/photo_10.jpg',
                                  height: 120.0,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 5.0),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                ),
                                child: Expanded(
                                  child: Column(
                                    children: [
                                      const Align(
                                        alignment: Alignment.centerLeft,
                                        child: Text(
                                          'Plain Dosa',
                                          style: TextStyle(
                                            color: kSecondaryColor,
                                            fontSize: 13.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 5.0),
                                      const Row(
                                        spacing: 5.0,
                                        children: [
                                          Icon(
                                            FontAwesomeIcons.fire,
                                            color: kInputColor,
                                            size: 12.0,
                                          ),
                                          Text(
                                            '320 kcal',
                                            style: TextStyle(
                                              color: kSecondaryColor,
                                              fontSize: 10.0,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          SizedBox(width: 5.0),
                                          Icon(
                                            FontAwesomeIcons.calculator,
                                            color: kInputColor,
                                            size: 12.0,
                                          ),
                                          Text(
                                            '320 gm',
                                            style: TextStyle(
                                              color: kSecondaryColor,
                                              fontSize: 10.0,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Row(
                                            children: [
                                              Icon(
                                                Icons.electric_bolt,
                                                color: kInputColor,
                                                size: 15.0,
                                              ),
                                              Text(
                                                '80',
                                                style: TextStyle(
                                                  color: kSecondaryColor,
                                                  fontSize: 15.0,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              MyIconButton(
                                                icon: Icons.add_circle_outline,
                                                color: kInputColor,
                                                size: 20.0,
                                                onPress: () {},
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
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
                SizedBox(
                  height: 100.0,
                  width: double.infinity,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (ctx, index) {
                      return Column(
                        children: [
                          CircleAvatar(
                            radius: 30.0,
                            backgroundImage: AssetImage(
                              imagesFour[index]['photo']!,
                            ),
                          ),
                          Text(
                            imagesFour[index]['title']!,
                            style: const TextStyle(
                              color: kSecondaryColor,
                              fontSize: 12.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      );
                    },
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 40.0),
                    itemCount: imagesFour.length,
                  ),
                ),
                const Text(
                  'Combination Breakfast',
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontSize: 17.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                BuildMenuBrowse(
                  sizedB: 15.0,
                  function: () {
                    Navigator.pushNamed(context, MenuBrowseScreen.screenRoute);
                  },
                ),
                const SizedBox(height: 15.0),
                const Text(
                  'Recommended Breakfast',
                  style: TextStyle(
                    color: kSecondaryColor,
                    fontSize: 17.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15.0),
                SizedBox(
                  height: 255.0,
                  width: double.infinity,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 180.0,
                        decoration: BoxDecoration(
                          color: kAuthColor,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: InkWell(
                          onTap: () {},
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(10.0),
                                  topRight: Radius.circular(10.0),
                                ),
                                child: Image.asset(
                                  finalImages[index],
                                  height: 130.0,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 5.0),
                              Expanded(
                                child: Column(
                                  children: [
                                    const Text(
                                      'Plain Dosa - 2 nos',
                                      style: TextStyle(
                                        color: kSecondaryColor,
                                        fontSize: 15.0,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    const SizedBox(height: 5.0),
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.electric_bolt,
                                          color: kInputColor,
                                          size: 20.0,
                                        ),
                                        Text(
                                          '180',
                                          style: TextStyle(
                                            color: kSecondaryColor,
                                            fontSize: 18.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 5.0),
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      spacing: 5.0,
                                      children: [
                                        Icon(
                                          FontAwesomeIcons.fire,
                                          color: kInputColor,
                                          size: 12.0,
                                        ),
                                        Text(
                                          '320 kcal',
                                          style: TextStyle(
                                            color: kSecondaryColor,
                                            fontSize: 10.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        SizedBox(width: 5.0),
                                        Icon(
                                          FontAwesomeIcons.calculator,
                                          color: kInputColor,
                                          size: 12.0,
                                        ),
                                        Text(
                                          '320 gm',
                                          style: TextStyle(
                                            color: kSecondaryColor,
                                            fontSize: 10.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        MyIconButton(
                                          icon: Icons.add_circle_outline,
                                          color: kInputColor,
                                          size: 23.0,
                                          onPress: () {},
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 12.0),
                    itemCount: finalImages.length,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
