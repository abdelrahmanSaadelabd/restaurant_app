import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';

Widget buildProgressBar(String label1, double value, String label2) {
  return Expanded(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label1,
          style: const TextStyle(
            color: kInputColor,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(
          width: 120.0,
          child: Slider(
            max: 60.0,
            activeColor: Colors.amber,
            inactiveColor: kInputColor,
            thumbColor: Colors.red,
            mouseCursor: MouseCursor.uncontrolled,
            value: value,
            onChanged: (value) {},
          ),
        ),
        Text(
          label2,
          style: const TextStyle(
            color: kInputColor,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}
