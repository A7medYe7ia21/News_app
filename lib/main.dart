import 'package:flutter/material.dart';
import 'package:tryiak/ask_pharmacy_screen.dart';
import 'package:tryiak/auth/sign_in.dart';
import 'package:tryiak/auth/sign_up_forpatient.dart';
import 'package:tryiak/auth/sign_up_forpharmacy.dart';
import 'package:tryiak/get_start_screen.dart';
import 'package:tryiak/home_screen.dart';
import 'package:tryiak/app_theme.dart';

void main() {
  runApp(const Tryiak());
}

class Tryiak extends StatelessWidget {
  const Tryiak({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routes: {
        HomeScreen.routeName: (context) => HomeScreen(),
        GetStartScreen.routeName: (context) => GetStartScreen(),
        SignUpForpharmacy.routeName: (context) => SignUpForpharmacy(),
        SignUpForpatient.routeName: (context) => SignUpForpatient(),
        SignIn.routeName: (context) => SignIn(),
        AskPharmacyScreen.routeName: (context) => AskPharmacyScreen(),
      },
      initialRoute: HomeScreen.routeName,
    );
  }
}
