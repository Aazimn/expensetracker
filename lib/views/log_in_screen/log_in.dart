import 'package:expensetracker/constants/color_constants.dart';
import 'package:expensetracker/model/expense_model/user_model.dart';
import 'package:expensetracker/services/db_helper.dart';
import 'package:expensetracker/views/home_screen/home_screen.dart';
import 'package:flutter/material.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  final TextEditingController namectrl = TextEditingController();

  final TextEditingController balancectrl = TextEditingController();

  final TextEditingController incomectrl = TextEditingController();
  DatabaseHelper databaseHelper = DatabaseHelper();

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  Future<void> _saveUser() async {
    // Validation
    if (namectrl.text.trim().isEmpty) {
      _showSnackBar('Please Enter a Name');
      return;
    }

    if (double.tryParse(balancectrl.text.trim()) == null) {
      _showSnackBar('Please Enter a Valid Number');
      return;
    }

    if (incomectrl.text.trim().isEmpty) {
      _showSnackBar('Please Enter a Valid Number');
      return;
    }

    try {
      UserModel userModel = UserModel(
        name: namectrl.text.trim(),
        totalBalance: int.parse(balancectrl.text.trim()),
        income: int.parse(incomectrl.text.trim()),
      );

      await databaseHelper.insertloginuser(userModel);

      if (!mounted) return;

      _showSnackBar('Expense Added Successfully!');

      // Clear controllers
      namectrl.clear();
      balancectrl.clear();
      incomectrl.clear();

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      _showSnackBar('Error: ${e.toString()}');
      print('Error adding expense: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.black,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Image.asset("assets/images/onboaring7.png"),
          ),

          Positioned(
            top: 0,
            right: 150,
            child: Image.asset("assets/images/onboaring5.png"),
          ),
          Positioned(
            top: 350,
            left: 0,
            right: 150,
            child: Image.asset("assets/images/onboaring6.png"),
          ),
          Positioned(
            top: 420,
            left: 0,
            child: Image.asset("assets/images/onboaring4.png"),
          ),
          Positioned(
            top: 120,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Text(
                  "You are just one step away!",
                  style: TextStyle(
                    color: ColorConstants.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),
                // 🔹 Form Container
                Container(
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.red.shade900,
                              const Color.fromARGB(255, 21, 4, 4),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          // color: Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [_buildTextField(namectrl, "Nick Name")],
                        ),
                      ),
                      SizedBox(height: 30),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.red.shade900,
                              const Color.fromARGB(255, 21, 4, 4),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          // color: Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            _buildTextField(balancectrl, "Total Balance"),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.red.shade900,
                              const Color.fromARGB(255, 21, 4, 4),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          // color: Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            _buildTextField(incomectrl, "Income per month"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 🔹 Bottom Button
          Positioned(
            bottom: 60,
            right: 30,
            child: GestureDetector(
              onTap: () {
                _saveUser();
              },
              child: Container(
                height: 71,
                width: 167,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.red.shade900,
                      const Color.fromARGB(255, 21, 4, 4),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),

                  borderRadius: BorderRadius.circular(35),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    "Let's Go",
                    style: TextStyle(
                      color: ColorConstants.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white, fontSize: 16),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white70),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
