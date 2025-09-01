import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';

class BuildSplash extends StatelessWidget {
  final VoidCallback onPressed1;
  final VoidCallback onPressed2;
  final String photo;
  final String text;

  const BuildSplash({
    super.key,
    required this.onPressed1,
    required this.onPressed2,
    required this.photo,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(
              onPressed: onPressed1,
              child: const Text(
                'Skip',
                style: TextStyle(
                  color: kSecondaryColor,
                  fontSize: 18.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Image.asset(
            photo,
            height: 350.0,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 35.0),
        Text(text, style: const TextStyle(color: kSecondaryColor)),
        const SizedBox(height: 40.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            MyIconButton(
              icon: Icons.chevron_right,
              size: 30.0,
              color: kSecondaryColor,
              onPress: onPressed2,
            ),
          ],
        ),
      ],
    );
  }
}
