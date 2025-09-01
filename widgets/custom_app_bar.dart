import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/my_icon_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget row;
  const CustomAppBar({super.key, required this.row});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: kPrimaryColor,
      leading: MyIconButton(
        icon: Icons.chevron_left,
        size: 40.0,
        color: kSecondaryColor,
        onPress: () {
          Navigator.pop(context);
        },
      ),
      title: row,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
