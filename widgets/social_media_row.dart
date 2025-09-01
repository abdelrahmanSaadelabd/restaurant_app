import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';

class SocialMediaRow extends StatelessWidget {
  const SocialMediaRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        MyRow(
          logo: 'images/google_logo.png',
          text: 'Log In With Google',
          onTap: () {},
        ),
        const SizedBox(width: 15.0),
        MyRow(
          logo: 'images/facebook_logo.png',
          text: 'Log In With Facebook',
          onTap: () {},
        ),
      ],
    );
  }
}

class MyRow extends StatelessWidget {
  final String logo;
  final String text;
  final VoidCallback onTap;
  const MyRow({
    super.key,
    required this.logo,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          CircleAvatar(radius: 13.0, backgroundImage: AssetImage(logo)),
          const SizedBox(width: 5.0),
          Text(
            text,
            style: const TextStyle(
              color: kSecondaryColor,
              fontSize: 12.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
