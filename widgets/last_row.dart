import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/my_text_button.dart';

class LastRow extends StatelessWidget {
  final VoidCallback onPress;
  final String title;
  final String text;
  const LastRow({
    super.key,
    required this.onPress,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: const TextStyle(
            color: kSecondaryColor,
            fontSize: 12.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        MyTextButton(
          onPressed: onPress,
          text: title,
          textSize: 12.0,
          textColor: Colors.orange,
        ),
      ],
    );
  }
}
