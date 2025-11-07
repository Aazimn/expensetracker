import 'package:expensetracker/model/expense_model/tracker_model.dart';
import 'package:expensetracker/services/db_helper.dart';
import 'package:expensetracker/views/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Add this to pubspec.yaml if not already there

class AddIncomeScreen extends StatefulWidget {
  const AddIncomeScreen({super.key});

  @override
  State<AddIncomeScreen> createState() => _AddIncomeScreenState();
}

class _AddIncomeScreenState extends State<AddIncomeScreen> {
  TextEditingController amountController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController transactionController = TextEditingController();
  DatabaseHelper databaseHelper = DatabaseHelper();

  DateTime? selectedDate;
  String? selectedCategory;

  final List<String> incomeCategories = [
    'Salary',
    'Freelance',
    'Business',
    'Investment',
    'Gift',
    'Bonus',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    // Set default date to today
    selectedDate = DateTime.now();
    transactionController.text = DateFormat('dd/MM/yyyy').format(selectedDate!);
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF8B2020),
              surface: Color(0xFF3D2C2A),
              onSurface: Colors.white,
            ),
            dialogBackgroundColor: const Color(0xFF3D2C2A),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
        transactionController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  Future<void> _saveIncome() async {
    // Validation
    if (amountController.text.trim().isEmpty) {
      _showSnackBar('Please enter an amount');
      return;
    }

    if (double.tryParse(amountController.text.trim()) == null) {
      _showSnackBar('Please enter a valid number');
      return;
    }

    if (titleController.text.trim().isEmpty) {
      _showSnackBar('Please select a title');
      return;
    }

    try {
      TrackerModel income = TrackerModel(
        amount: amountController.text.trim(),
        description: descriptionController.text.trim(),
        title: titleController.text.trim(),
        type: 'INCOME',
        // Add date if your model supports it
        // date: transactionController.text.trim(),
      );

      await databaseHelper.insertuser(income);

      if (!mounted) return;

      // Clear controllers
      amountController.clear();
      descriptionController.clear();
      titleController.clear();
      transactionController.clear();
      selectedCategory = null;

      // Reset date to today
      setState(() {
        selectedDate = DateTime.now();
        transactionController.text = DateFormat(
          'dd/MM/yyyy',
        ).format(selectedDate!);
      });

      // Navigate back and refresh dashboard
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const DashboardScreen()),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;
      _showSnackBar('Error: ${e.toString()}');
      print('Error adding income: $e');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3D2C2A), Color(0xFF8B2020)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight:
                    MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.top,
              ),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            'Add Income',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.keyboard_arrow_down,
                            color: Colors.white,
                            size: 28,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Amount Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            'How much?',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            controller: amountController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            textAlign: TextAlign.center,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "0",
                              hintStyle: TextStyle(
                                fontSize: 100,
                                color: Colors.white,
                              ),
                            ),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 80,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Input Fields Section
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 32,
                      ),
                      child: Column(
                        children: [
                          buildTextField(titleController, "Title"),

                          const SizedBox(height: 24),

                          // Description Field
                          buildTextField(descriptionController, "Description"),

                          const SizedBox(height: 24),

                          // Transaction Date Field with Date Picker
                          InkWell(
                            onTap: () => _selectDate(context),
                            child: Container(
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: Colors.white54,
                                    width: 1,
                                  ),
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    transactionController.text.isEmpty
                                        ? 'Transaction Date'
                                        : transactionController.text,
                                    style: TextStyle(
                                      color: transactionController.text.isEmpty
                                          ? Colors.white70
                                          : Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const Icon(
                                    Icons.calendar_today,
                                    color: Colors.white70,
                                    size: 20,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),

      // Save Button
      floatingActionButton: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.transparent,
          elevation: 0,
          onPressed: _saveIncome,
          child: Icon(Icons.check, color: Colors.green.shade700, size: 48),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  // Reusable TextField builder
  Widget buildTextField(TextEditingController controller, String hintText) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white54, width: 1)),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.white70, fontSize: 16),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }

  @override
  void dispose() {
    amountController.dispose();
    descriptionController.dispose();
    titleController.dispose();
    transactionController.dispose();
    super.dispose();
  }
}
