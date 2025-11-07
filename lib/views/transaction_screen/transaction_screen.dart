import 'package:expensetracker/services/db_helper.dart';
import 'package:flutter/material.dart';
import 'package:expensetracker/constants/color_constants.dart';
import 'package:pie_chart/pie_chart.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  final DatabaseHelper dbHelper = DatabaseHelper();
  String selectedType = "EXPENSE";
  List<Map<String, dynamic>> transactions = [];
  int totalExpense = 0;
  int totalIncome = 0;
  int userInitialBalance = 0;

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    await dbHelper.initdb();
    final data = await dbHelper.getAll();

    final filtered = data.where((e) => e["TYPE"] == selectedType).toList();
    final expense = await dbHelper.getTotalByType("EXPENSE");
    final income = await dbHelper.getTotalByType("INCOME");
    int balance = await dbHelper.getUserBalance();

    setState(() {
      transactions = filtered;
      totalExpense = expense;
      totalIncome = income;
      userInitialBalance = balance;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.black,
      appBar: AppBar(
        backgroundColor: ColorConstants.black,
        title: const Text(
          "Transactions",
          style: TextStyle(color: Colors.white, fontSize: 22),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔹 Toggle Buttons
            Container(
              height: 55,
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  _buildToggle("EXPENSE", "Expense", Colors.redAccent),
                  _buildToggle("INCOME", "Income", Colors.greenAccent),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Balance + Pie Chart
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
                borderRadius: BorderRadius.circular(25),
              ),
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 💬 Balance + Summary Text
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Available balance",
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "₹ ${userInitialBalance + totalIncome - totalExpense}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Text(
                            "Spent: ",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            "₹$totalExpense",
                            style: const TextStyle(
                              color: Colors.redAccent,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Text(
                            "Earned: ",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            "₹$totalIncome",
                            style: const TextStyle(
                              color: Colors.greenAccent,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // 🥧 Pie Chart
                  PieChart(
                    dataMap: {
                      "Expense": totalExpense.toDouble(),
                      "Income": totalIncome.toDouble(),
                    },
                    animationDuration: const Duration(milliseconds: 800),
                    chartLegendSpacing: 0,
                    chartRadius: MediaQuery.of(context).size.width / 4.2,
                    colorList: [
                      Colors.redAccent.shade100,
                      Colors.greenAccent.shade100,
                    ],
                    chartType: ChartType.ring,
                    ringStrokeWidth: 18,
                    centerText: "",
                    legendOptions: const LegendOptions(showLegends: false),
                    chartValuesOptions: const ChartValuesOptions(
                      showChartValueBackground: false,
                      showChartValues: false,
                      showChartValuesInPercentage: false,
                    ),
                    gradientList: [
                      [Colors.redAccent.shade100, Colors.red.shade900],
                      [Colors.greenAccent.shade100, Colors.green.shade700],
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Transaction List
            Expanded(
              child: transactions.isEmpty
                  ? const Center(
                      child: Text(
                        "No transactions yet",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: transactions.length,
                      itemBuilder: (context, index) {
                        final item = transactions[index];
                        final isExpense = item["TYPE"] == "EXPENSE";
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            // gradient: LinearGradient(
                            //   colors: [
                            //     Colors.red.shade900,
                            //     const Color.fromARGB(255, 21, 4, 4),
                            //   ],
                            //   begin: Alignment.topLeft,
                            //   end: Alignment.bottomRight,
                            // ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Container(
                            // margin: const EdgeInsets.symmetric(vertical: 8),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.red.shade900,
                                  const Color.fromARGB(255, 21, 4, 4),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      height: 45,
                                      width: 45,
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.6),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Icon(
                                        Icons.account_balance_wallet,
                                        color: Colors.white,
                                        size: 26,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item["TITLE"],
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item["DISCRIPTION"],
                                          style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 10),
                                    Icon(
                                      isExpense
                                          ? Icons.arrow_upward
                                          : Icons.arrow_downward,
                                      color: isExpense
                                          ? Colors.red
                                          : Colors.green,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    Icon(
                                      isExpense
                                          ? Icons.arrow_upward
                                          : Icons.arrow_downward,
                                      color: isExpense
                                          ? Colors.red
                                          : Colors.green,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(
                                      (isExpense ? "- " : "+ ") +
                                          "₹${item["AMOUNT"]}",
                                      style: TextStyle(
                                        color: isExpense
                                            ? Colors.redAccent
                                            : Colors.greenAccent,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () async {
                                        // Confirm delete
                                        showDialog(
                                          context: context,
                                          builder: (ctx) => AlertDialog(
                                            title: const Text(
                                              "Delete Transaction",
                                            ),
                                            content: const Text(
                                              "Are you sure you want to delete this transaction?",
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () =>
                                                    Navigator.pop(ctx),
                                                child: const Text("Cancel"),
                                              ),
                                              TextButton(
                                                onPressed: () async {
                                                  Navigator.pop(ctx);
                                                  await dbHelper.deleteUser(
                                                    item["ID"],
                                                  );
                                                  await _loadTransactions(); // 👈 delete from DB

                                                  setState(
                                                    () {},
                                                  ); // refresh the list
                                                },
                                                child: const Text(
                                                  "Delete",
                                                  style: TextStyle(
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggle(String type, String label, Color color) {
    final isSelected = selectedType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedType = type;
          });
          _loadTransactions();
        },
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.white70,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
