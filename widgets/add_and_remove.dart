import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';

class AddAndRemove extends StatefulWidget {
  const AddAndRemove({super.key});

  @override
  State<AddAndRemove> createState() => _AddAndRemoveState();
}

class _AddAndRemoveState extends State<AddAndRemove> {
  int _count = 1;

  void _incrementCount() {
    setState(() {
      _count >= 0 ? _count++ : null;
    });
  }

  void _decrementCount() {
    setState(() {
      _count > 1 ? _count-- : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        MyIconButton(
          icon: Icons.remove_circle_outline,
          size: 28.0,
          color: kInputColor,
          onPress: () {
            _decrementCount();
          },
        ),
        Text(
          '$_count',
          style: const TextStyle(
            color: kSecondaryColor,
            fontSize: 25.0,
            fontWeight: FontWeight.w800,
          ),
        ),
        MyIconButton(
          icon: Icons.add_circle_outline,
          size: 28.0,
          color: kInputColor,
          onPress: () {
            _incrementCount();
          },
        ),
      ],
    );
  }
}
