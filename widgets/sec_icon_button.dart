import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';

class SecIconButton extends StatelessWidget {
  final VoidCallback onpress;
  const SecIconButton({super.key, required this.onpress});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      child: IconButton(
        onPressed: onpress,
        icon: Container(
          padding: const EdgeInsets.all(3),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: kTextFieldColor,
          ),
          child: const Icon(
            Icons.chevron_left,
            color: kSecondaryColor,
            size: 30,
          ),
        ),
      ),
    );
  }
}
