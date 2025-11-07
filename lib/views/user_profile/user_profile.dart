import 'package:expensetracker/services/db_helper.dart';
import 'package:flutter/material.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  DatabaseHelper databaseHelper = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Background Circles
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0xFFB22222), Color(0xFF000000)],
                  radius: 0.7,
                ),
              ),
            ),
          ),
          Positioned(
            top: 120,
            right: -120,
            child: Container(
              width: 280,
              height: 280,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0xFF1E3C72), Color(0xFF2A5298)],
                  radius: 0.7,
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 100,
            left: -80,
            child: Container(
              width: 220,
              height: 220,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0xFF00A99D), Color(0xFF000000)],
                  radius: 0.7,
                ),
              ),
            ),
          ),

          // Foreground content
          Center(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: databaseHelper.getAlluser(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator(color: Colors.white);
                } else if (snapshot.hasError) {
                  return Text(
                    "Error: ${snapshot.error}",
                    style: const TextStyle(color: Colors.white),
                  );
                } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                  final user = snapshot.data!.first;
                  return _buildProfileContent(user["NAME"]);
                } else {
                  return const Text(
                    "No user found!",
                    style: TextStyle(color: Colors.white),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  // Profile content builder
  Widget _buildProfileContent(String userName) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Logo Icon
        Image.asset("assets/images/moneybag.png", height: 70, width: 70),
        const SizedBox(height: 30),

        // App Name
        const Text(
          "Xpense",
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontFamily: 'Orbitron',
            letterSpacing: 2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 40),

        // Designer Credit (Dynamic)
        const Text(
          "Designed By",
          style: TextStyle(
            color: Colors.white70,
            fontSize: 20,
            fontWeight: FontWeight.w400,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          userName,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 25),
      ],
    );
  }
}
