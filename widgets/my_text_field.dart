import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';

class MyTextField extends StatefulWidget {
  final String hitText;
  final IconData icon;
  final bool isPass;

  const MyTextField({
    super.key,
    required this.hitText,
    required this.icon,
    this.isPass = false,
  });

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  late bool isObscured;

  @override
  void initState() {
    super.initState();
    isObscured = widget.isPass;
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: widget.isPass
          ? TextInputType.visiblePassword
          : TextInputType.emailAddress,
      obscureText: isObscured,
      cursorColor: kSecondaryColor,
      style: const TextStyle(
        color: kSecondaryColor,
        fontSize: 15,
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: kTextFieldColor,
        prefixIcon: Icon(widget.icon, size: 25.0, color: kInputColor),
        hintText: widget.hitText,
        hintStyle: const TextStyle(color: kInputColor),
        suffixIcon: widget.isPass
            ? MyIconButton(
                icon: isObscured
                    ? Icons.visibility_off_outlined
                    : Icons.visibility,
                color: kInputColor,
                size: 25.0,
                onPress: () {
                  setState(() {
                    isObscured = !isObscured;
                  });
                },
              )
            : null,
        contentPadding: const EdgeInsets.all(10.0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
