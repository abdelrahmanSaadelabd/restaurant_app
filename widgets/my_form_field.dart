import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';

class MyFormField extends StatefulWidget {
  final TextEditingController controller;
  final String text;
  const MyFormField({super.key, required this.controller, required this.text});

  @override
  State<MyFormField> createState() => _MyFormFieldState();
}

class _MyFormFieldState extends State<MyFormField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      cursorColor: kSecondaryColor,
      style: const TextStyle(
        color: Colors.redAccent,
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: kTextFieldColor,
        hintText: widget.text,
        hintStyle: const TextStyle(
          color: kInputColor,
          fontSize: 15.0,
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
