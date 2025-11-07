import 'package:expensetracker/constants/color_constants.dart';
import 'package:expensetracker/services/db_helper.dart';
import 'package:expensetracker/views/home_screen/home_screen.dart';
import 'package:expensetracker/views/on_boaring_screen/on_boaring_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  DatabaseHelper databaseHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    checkUserInDatabase();
  }

  Future<void> checkUserInDatabase() async {
    await databaseHelper.initdb();
    final users = await databaseHelper.getAlluser();

    // Wait for 3 seconds before navigating
    Future.delayed(const Duration(seconds: 3), () {
      if (users.isNotEmpty) {
        // If user table has at least one user
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
        );
      } else {
        // No user found → go to onboarding
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnBoaringScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.black,
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                "assets/images/recordcircletop.png",
                height: 300,
                width: 300,
              ),
            ],
          ),
          Image.asset(
            "assets/images/moneybag.png",
            height: 113,
            width: 113,
          ),
          const SizedBox(height: 20),
          const Text(
            "Xpense",
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 45),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset(
                "assets/images/recordcircle.png",
                height: 300,
                width: 300,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
