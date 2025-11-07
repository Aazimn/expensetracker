import 'package:expensetracker/services/db_helper.dart';
import 'package:expensetracker/views/expense_screen/expense_screen.dart';
import 'package:expensetracker/views/income_screen/income_screen.dart';
import 'package:expensetracker/views/settings_screen/settings_screen.dart';
import 'package:expensetracker/views/transaction_screen/transaction_screen.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isExpanded = false;
  DatabaseHelper databaseHelper = DatabaseHelper();
  int userInitialBalance = 0;
  int totalIncome = 0;
  int totalExpense = 0;

  void _toggleExpanded() {
    setState(() => _isExpanded = !_isExpanded);
  }

  Future<void> calculateTotals() async {
    int income = await databaseHelper.getTotalByType("INCOME");
    int expense = await databaseHelper.getTotalByType("EXPENSE");
    int balance = await databaseHelper.getUserBalance();

    setState(() {
      totalIncome = income;
      totalExpense = expense;
      userInitialBalance = balance;
    });
  }

  @override
  void initState() {
    super.initState();
    calculateTotals();
  }

  @override
  Widget build(BuildContext context) {
    num total = totalIncome + totalExpense == 0
        ? 1
        : totalIncome + totalExpense;

    return Scaffold(
      backgroundColor: const Color(0xFF2B1917),
      floatingActionButton: buildFloatingButtons(context),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHeader(context),
              const SizedBox(height: 20),
              buildBalanceCard(context, total),
              const SizedBox(height: 25),
              buildRecentTransactionHeader(context),
              const SizedBox(height: 12),
              buildTransactionList(),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Header section
  Row buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.white,
          child: Image.asset("assets/images/moneybag.png"),
        ),
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsScreen()),
            );
          },
          icon: const Icon(Icons.settings, color: Colors.white70),
        ),
      ],
    );
  }

  // 🔹 Balance card with pie chart
  Widget buildBalanceCard(BuildContext context, num total) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red.shade900, const Color.fromARGB(255, 21, 4, 4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // 🔸 Left side
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Available Balance",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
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
              const SizedBox(height: 20),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.circle, color: Colors.red, size: 10),
                          SizedBox(width: 6),
                          Text("Spent", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                      Text(
                        "₹ $totalExpense",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: const [
                          Icon(Icons.circle, color: Colors.green, size: 10),
                          SizedBox(width: 6),
                          Text("Earned", style: TextStyle(color: Colors.white)),
                        ],
                      ),
                      Text(
                        "₹ $totalIncome",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),

          // 🔸 Right side (Pie chart)
          SizedBox(
            height: 120,
            width: 160,
            child: PieChart(
              dataMap: {
                "Expense": totalExpense.toDouble(),
                "Income": totalIncome.toDouble(),
              },
              animationDuration: const Duration(milliseconds: 800),
              chartType: ChartType.ring,
              ringStrokeWidth: 14,
              colorList: [Colors.redAccent, Colors.greenAccent],
              chartRadius: 80,
              chartLegendSpacing: 0,
              legendOptions: const LegendOptions(showLegends: false),
              chartValuesOptions: const ChartValuesOptions(
                showChartValues: false,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Floating Action Buttons
  Widget buildFloatingButtons(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        if (_isExpanded)
          GestureDetector(
            onTap: _toggleExpanded,
            child: Container(
              color: Colors.black.withOpacity(0.3),
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
            ),
          ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (_isExpanded) ...[
              buildFabButton(
                label: 'Income',
                color: Colors.green,
                heroTag: 'incomeFAB',
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddIncomeScreen(),
                    ),
                  );

                  if (!mounted) return;
                  if (result == true) {
                    _toggleExpanded();
                    await calculateTotals();
                    setState(() {});
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Income Added Successfully!"),
                        duration: Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 12),
              buildFabButton(
                label: 'Expense',
                color: Colors.red,
                heroTag: 'expenseFAB',
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddExpenseScreen(),
                    ),
                  );

                  if (!mounted) return;
                  if (result == true) {
                    _toggleExpanded();
                    await calculateTotals();
                    setState(() {});
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Expense Added Successfully!"),
                        duration: Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
              ),
              const SizedBox(height: 12),
            ],
            FloatingActionButton(
              heroTag: 'mainFAB', // ✅ unique hero tag
              backgroundColor: _isExpanded
                  ? Colors.grey.shade800
                  : Colors.red.shade400,
              onPressed: _toggleExpanded,
              child: AnimatedRotation(
                duration: const Duration(milliseconds: 200),
                turns: _isExpanded ? 0.125 : 0,
                child: const Icon(Icons.add, size: 32, color: Colors.white),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 🔹 Individual FAB builder
  Widget buildFabButton({
    required String label,
    required Color color,
    required VoidCallback onPressed,
    required String heroTag,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 12),
        FloatingActionButton(
          heroTag: heroTag, // ✅ each FAB now unique
          backgroundColor: color,
          onPressed: onPressed,
          child: Icon(
            label == 'Income' ? Icons.arrow_downward : Icons.arrow_upward,
            size: 28,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  // 🔹 Recent Transactions Header
  Row buildRecentTransactionHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Recent transactions",
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TransactionScreen(),
              ),
            ).then((_) async {
              // 👇 Refresh your totals here
              await calculateTotals();
              setState(() {});
            });
          },
          icon: const Icon(Icons.double_arrow, color: Colors.white70),
        ),
      ],
    );
  }

  // 🔹 Transaction List
  Widget buildTransactionList() {
    return Expanded(
      child: FutureBuilder(
        future: databaseHelper.getAll(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final data = snapshot.data!;
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final t = data[index];
                bool isExpense = t["TYPE"] == "EXPENSE";
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.red.shade900,
                        const Color.fromARGB(255, 21, 4, 4),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: Colors.black54,
                            child: Icon(
                              Icons.account_balance,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${t["TITLE"]}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "${t["DISCRIPTION"]}",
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
                            color: isExpense ? Colors.red : Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                          Icon(
                            isExpense
                                ? Icons.arrow_upward
                                : Icons.arrow_downward,
                            color: isExpense ? Colors.red : Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            (isExpense ? "- " : "+ ") + "₹${t["AMOUNT"]}",
                            style: TextStyle(
                              color: isExpense ? Colors.red : Colors.green,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            onPressed: () async {
                              // Confirm delete
                              showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text("Delete Transaction"),
                                  content: const Text(
                                    "Are you sure you want to delete this transaction?",
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx),
                                      child: const Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () async {
                                        Navigator.pop(ctx);
                                        await databaseHelper.deleteUser(
                                          t["ID"],
                                        ); // 👈 delete from DB
                                        await calculateTotals();
                                        setState(() {}); // refresh the list
                                      },
                                      child: const Text(
                                        "Delete",
                                        style: TextStyle(color: Colors.red),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                            icon: const Icon(Icons.delete, color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
