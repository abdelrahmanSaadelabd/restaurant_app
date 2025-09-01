import 'package:flutter/material.dart';
import 'package:restaurant_app/auth_screens/change_screen.dart';
import 'package:restaurant_app/auth_screens/forget_screen.dart';
import 'package:restaurant_app/auth_screens/login_screen.dart';
import 'package:restaurant_app/auth_screens/need_help_screen.dart';
import 'package:restaurant_app/auth_screens/signup_screen.dart';
import 'package:restaurant_app/auth_screens/verify1_screen.dart';
import 'package:restaurant_app/auth_screens/verify2_screen.dart';
import 'package:restaurant_app/calorie_counter_screens/calorie_screen.dart';
import 'package:restaurant_app/calorie_counter_screens/set_calorie_screen.dart';
import 'package:restaurant_app/calorie_counter_screens/user_calorie_screen.dart';
import 'package:restaurant_app/calorie_counter_screens/user_intake_screen.dart';
import 'package:restaurant_app/home_payment_order_screens/booking_doc_screen.dart';
import 'package:restaurant_app/home_payment_order_screens/card_screen.dart';
import 'package:restaurant_app/home_payment_order_screens/cart_screen.dart';
import 'package:restaurant_app/home_payment_order_screens/home_screen.dart';
import 'package:restaurant_app/home_payment_order_screens/menu_browse_screen.dart';
import 'package:restaurant_app/home_payment_order_screens/payment_screen.dart';
import 'package:restaurant_app/home_payment_order_screens/previous_order_screen.dart';
import 'package:restaurant_app/home_payment_order_screens/single_product_screen.dart';
import 'package:restaurant_app/settings_screens/add_card_screen.dart';
import 'package:restaurant_app/settings_screens/contact_screen.dart';
import 'package:restaurant_app/settings_screens/favorites_screen.dart';
import 'package:restaurant_app/settings_screens/reservation_screen.dart';
import 'package:restaurant_app/settings_screens/profile_screen.dart';
import 'package:restaurant_app/splash_screens/splash1.dart';
import 'package:restaurant_app/splash_screens/splash2.dart';
import 'package:restaurant_app/splash_screens/splash3.dart';
import 'package:restaurant_app/table_reservation_scraans/booking_table_screen.dart';
import 'package:restaurant_app/table_reservation_scraans/choose_table_screen.dart';
import 'package:restaurant_app/table_reservation_scraans/confirm_table_screen.dart';
import 'package:restaurant_app/table_reservation_scraans/success_table_screen.dart';
import 'package:restaurant_app/tabs_screens.dart';

void main() {
  // WidgetsFlutterBinding.ensureInitialized();
  // await getInitit();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      initialRoute: Splash1.screenRoute,
      routes: {
        Splash1.screenRoute: (context) => const Splash1(),
        Splash2.screenRoute: (context) => const Splash2(),
        Splash3.screenRoute: (context) => const Splash3(),
        LoginScreen.screenRoute: (context) => const LoginScreen(),
        ForgetScreen.screenRoute: (context) => const ForgetScreen(),
        NeedHelpScreen.screenRoute: (context) => const NeedHelpScreen(),
        SignupScreen.screenRoute: (context) => const SignupScreen(),
        Verify1Screen.screenRoute: (context) => const Verify1Screen(),
        Verify2Screen.screenRoute: (context) => const Verify2Screen(),
        ChangeScreen.screenRoute: (context) => const ChangeScreen(),
        TabsBarScreens.screenRoute: (context) => const TabsBarScreens(),
        HomeScreen.screenRoute: (context) => const HomeScreen(),
        SingleProductScreen.screenRoute: (context) =>
            const SingleProductScreen(),
        MenuBrowseScreen.screenRoute: (context) => const MenuBrowseScreen(),
        CartScreen.screenRoute: (context) => const CartScreen(),
        PaymentScreen.screenRoute: (context) => const PaymentScreen(),
        CardScreen.screenRoute: (context) => const CardScreen(),
        BookingDocScreen.screenRoute: (context) => const BookingDocScreen(),
        PreviousOrderScreen.screenRoute: (context) =>
            const PreviousOrderScreen(),
        ProfileScreen.screenRoute: (context) => const ProfileScreen(),
        ContactScreen.screenRoute: (context) => const ContactScreen(),
        FavoritesScreen.screenRoute: (context) => const FavoritesScreen(),
        AddCardScreen.screenRoute: (context) => const AddCardScreen(),
        ReservationScreen.screenRoute: (context) => const ReservationScreen(),
        BookingTableScreen.screenRoute: (context) => const BookingTableScreen(),
        ChooseTableScreen.screenRoute: (context) => const ChooseTableScreen(),
        ConfirmTableScreen.screenRoute: (context) => const ConfirmTableScreen(),
        SuccessTableScreen.screenRoute: (context) => const SuccessTableScreen(),
        CalorieScreen.screenRoute: (context) => const CalorieScreen(),
        SetCalorieScreen.screenRoute: (context) => const SetCalorieScreen(),
        UserCalorieScreen.screenRoute: (context) => const UserCalorieScreen(),
        UserIntakeScreen.screenRoute: (context) => const UserIntakeScreen(),
      },
    );
  }
}
