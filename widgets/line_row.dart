import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';

class LineRow extends StatelessWidget {
  const LineRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(height: 0.5, width: 100.0, color: kInputColor),
        const SizedBox(width: 15.0),
        const Text(
          'OR',
          style: TextStyle(
            color: kSecondaryColor,
            fontSize: 15.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 15.0),
        Container(height: 0.5, width: 100.0, color: kInputColor),
      ],
    );
  }
}
