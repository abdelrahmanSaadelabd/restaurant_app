import 'package:flutter/material.dart';
import 'package:restaurant_app/constants.dart';
import 'package:restaurant_app/widgets/custom_app_bar.dart';

class NeedHelpScreen extends StatelessWidget {
  static const screenRoute = '/need_help_screen';

  const NeedHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: kPrimaryColor,
      appBar: CustomAppBar(row: Row()),
      body: SafeArea(
        child: Center(
          child: Text(
            'Need Help Screen ',
            style: TextStyle(color: kSecondaryColor),
          ),
        ),
      ),
    );
  }
}
