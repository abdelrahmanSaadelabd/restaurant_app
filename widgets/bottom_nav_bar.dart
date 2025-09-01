import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';

class BottomNavBar extends StatelessWidget {
  final Widget widget;
  const BottomNavBar({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70.0,
      decoration: const BoxDecoration(
        color: kAuthColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.0),
          topRight: Radius.circular(25.0),
        ),
      ),
      child: widget,
    );
  }
}
