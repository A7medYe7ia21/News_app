import 'package:flutter/material.dart';
import 'package:tryiak/home_screen.dart';

void main() {
  runApp(Tryiak());
}

class Tryiak extends StatelessWidget {
  const Tryiak({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {HomeScreen.routeName: (context) => HomeScreen()},
      initialRoute: HomeScreen.routeName,
    );
  }
}
