import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:supabase_flutter/supabase_flutter.dart';
=======
import 'package:tryiak/ask_pharmacy_screen.dart';
>>>>>>> feature/home-tab
import 'package:tryiak/auth/sign_in.dart';
import 'package:tryiak/auth/sign_up_forpatient.dart';
import 'package:tryiak/auth/sign_up_forpharmacy.dart';
import 'package:tryiak/auth/get_start_screen.dart';
import 'package:tryiak/home_screen.dart';
import 'package:tryiak/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://abpdbywvoyhwlsvwhfov.supabase.co', // من لوحة supabase
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFicGRieXd2b3lod2xzdndoZm92Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjAzNDQ5OTAsImV4cCI6MjA3NTkyMDk5MH0.lVhoCNGawH75XsSibsF57Ce8teyNXr8d3tb-7Zaopkc',
  );

  runApp(Tryiak());
}

class Tryiak extends StatelessWidget {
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
