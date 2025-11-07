import 'package:expensetracker/constants/color_constants.dart';
import 'package:expensetracker/model/expense_model/user_model.dart';
import 'package:expensetracker/services/db_helper.dart';
import 'package:expensetracker/views/home_screen/home_screen.dart';
import 'package:flutter/material.dart';

class UpdateScreen extends StatefulWidget {
  const UpdateScreen({super.key});

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  final TextEditingController namectrl = TextEditingController();
  final TextEditingController balancectrl = TextEditingController();
  final TextEditingController incomectrl = TextEditingController();
  final DatabaseHelper dbHelper = DatabaseHelper();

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
            top: 30,
            left: 160,
            child: Image.asset(
              height: 60,
              width: 60,
              "assets/images/moneybag.png",
            ),
          ),
          Positioned(
            top: 120,
            left: 25,
            child: Text(
              "Update Information",
              style: TextStyle(fontSize: 40, color: Colors.white),
            ),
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
            top: 180,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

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
                  padding: const EdgeInsets.all(20),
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
              onTap: () async {
                if (namectrl.text.isEmpty ||
                    balancectrl.text.isEmpty ||
                    incomectrl.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please fill all fields")),
                  );
                  return;
                }

                // fetch the first user record (assuming single user)
                final users = await dbHelper.getAlluser();
                if (users.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("No user found to update")),
                  );
                  return;
                }

                // get ID of first user
                final existingUser = UserModel.fromMap(users.first);

                // create updated model
                final updatedUser = UserModel(
                  id: existingUser.id,
                  name: namectrl.text.trim(),
                  totalBalance: int.parse(balancectrl.text.trim()),
                  income: int.parse(incomectrl.text.trim()),
                );

                // update in DB
                await dbHelper.updateuser(updatedUser);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("User updated successfully!")),
                );

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DashboardScreen(),
                  ),
                );
              },
              child: Container(
                height: 71,
                width: 167,
                decoration: BoxDecoration(
                  color: Colors.white,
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
                    "Update",
                    style: TextStyle(
                      color: Colors.red,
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
        labelStyle: const TextStyle(color: Colors.white70, fontSize: 16),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white38),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
