import 'package:flutter/material.dart';

class MyElevatedButton extends StatelessWidget {
  final Color color;
  final double width;
  final double height;
  final VoidCallback onPress;
  final String text;
  final Color textColor;
  final double textSize;

  const MyElevatedButton({
    super.key, required this.color, required this.width, required this.height, required this.onPress, required this.text, required this.textSize, required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: Size(width, height),
      ),
      onPressed: onPress,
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
