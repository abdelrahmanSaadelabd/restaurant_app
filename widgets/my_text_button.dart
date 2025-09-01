import 'package:flutter/material.dart';

class MyTextButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final double textSize;
  final Color textColor;
  const MyTextButton({
    super.key, required this.onPressed, required this.text, required this.textSize, required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: textSize,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
