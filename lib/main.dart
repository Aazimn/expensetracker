import 'package:expensetracker/views/home_screen/home_screen.dart';
import 'package:expensetracker/views/income_screen/income_screen.dart';
import 'package:expensetracker/views/log_in_screen/log_in.dart';
import 'package:expensetracker/views/on_boaring_screen/on_boaring_screen.dart';
import 'package:expensetracker/views/splash_screen/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatefulWidget {
  const Myapp({super.key});

  @override
  State<Myapp> createState() => _MyappState();
}

class _MyappState extends State<Myapp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
