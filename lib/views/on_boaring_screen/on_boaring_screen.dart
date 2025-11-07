import 'package:expensetracker/constants/color_constants.dart';
import 'package:expensetracker/views/log_in_screen/log_in.dart';
import 'package:flutter/material.dart';

class OnBoaringScreen extends StatefulWidget {
  const OnBoaringScreen({super.key});

  @override
  State<OnBoaringScreen> createState() => _OnBoaringScreenState();
}

class _OnBoaringScreenState extends State<OnBoaringScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.black,
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 150, right: 100),
                child: Image.asset(
                  height: 324,
                  width: 324,
                  "assets/images/onboaring3.png",
                ),
              ),
              SizedBox(height: 130),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        "Welcome To",
                        style: TextStyle(
                          color: ColorConstants.white,
                          fontSize: 40,
                        ),
                      ),
                      Text(
                        "Xpense",
                        style: TextStyle(
                          color: ColorConstants.white,
                          fontSize: 40,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 20),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Loginscreen()),
                      );
                    },
                    child: Icon(
                      Icons.arrow_circle_right_rounded,
                      size: 100,
                      color: ColorConstants.white,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(padding: EdgeInsetsGeometry.all(15)),
                  Text(
                    "The best way to track your expenses.",
                    style: TextStyle(color: ColorConstants.white, fontSize: 16),
                  ),
                ],
              ),
            ],
          ),
          Positioned(
            top: 350,
            right: 200,
            child: Image.asset(
              height: 246,
              width: 244,
              "assets/images/onboaring2.png",
            ),
          ),
          Positioned(
            left: 50,
            child: Image.asset(
              height: 507,
              width: 506,
              "assets/images/onboaring1.png",
            ),
          ),
        ],
      ),
    );
  }
}
