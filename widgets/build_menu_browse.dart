import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';

class BuildMenuBrowse extends StatelessWidget {
  final double sizedB;
  final VoidCallback function;
  const BuildMenuBrowse({
    super.key,
    required this.sizedB,
    required this.function,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 525,
      width: double.infinity,
      child: ListView.separated(
        shrinkWrap: true,
        itemCount: 4,
        physics: const NeverScrollableScrollPhysics(),
        separatorBuilder: (context, index) => SizedBox(height: sizedB),
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Container(
              height: 130.0,
              width: double.infinity,
              decoration: BoxDecoration(
                color: kAuthColor,
                borderRadius: BorderRadius.circular(15.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: function,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(15.0),
                        bottomLeft: Radius.circular(15.0),
                      ),
                      child: Image.asset(
                        'images/photo_5.jpg',
                        height: 130.0,
                        width: 150.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Appam & Stew - 2 nos',
                                style: TextStyle(
                                  color: kSecondaryColor,
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              MyIconButton(
                                icon: Icons.favorite_outline,
                                color: kInputColor,
                                size: 23.0,
                                onPress: () {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 10.0),
                          const Row(
                            children: [
                              Icon(
                                FontAwesomeIcons.fire,
                                color: kInputColor,
                                size: 12.0,
                              ),
                              SizedBox(width: 5.0),
                              Text(
                                '320 kcal',
                                style: TextStyle(
                                  color: kSecondaryColor,
                                  fontSize: 10.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(width: 15.0),
                              Icon(
                                FontAwesomeIcons.calculator,
                                color: kInputColor,
                                size: 12.0,
                              ),
                              SizedBox(width: 5.0),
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
                          const SizedBox(height: 10.0),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Row(
                                children: [
                                  Icon(
                                    Icons.electric_bolt,
                                    color: kInputColor,
                                    size: 20.0,
                                  ),
                                  SizedBox(width: 5.0),
                                  Text(
                                    '180',
                                    style: TextStyle(
                                      color: kSecondaryColor,
                                      fontSize: 17.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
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
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
