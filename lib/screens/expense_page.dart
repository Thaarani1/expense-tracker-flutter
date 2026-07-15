import 'package:flutter/material.dart';
import '../models/expense_model.dart';
import 'package:hive/hive.dart';

class ExpensePage extends StatefulWidget {
  const ExpensePage({super.key});

  @override
  State<ExpensePage> createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> {
  final expensesbox = Hive.box<ExpenseModel>("expenses");

  List<ExpenseModel> get expenses => expensesbox.values.toList();

  final double totalAmount = 5000;

  double get totalExpense =>
      expenses.fold(0.0, (sum, item) => sum + item.amount);

  double get totalBalance => totalAmount - totalExpense;

  void confirmDelete(int index) async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Expense"),
        content: const Text("Are you sure you want to delete?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              await expensesbox.deleteAt(index);

              Navigator.pop(context);

              setState(() {});
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ExpenseX"),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
        onPressed: () async {
          final newExpense =
              await Navigator.pushNamed(context, "/add-expense")
                  as ExpenseModel;

          setState(() {
            expensesbox.add(newExpense);
          });
        },
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Total Expenses: $totalExpense"),
                Text("Balance: $totalBalance"),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                final expense = expenses[index];

                return ExpenseHome(
                  title: expense.title,
                  date: expense.date,
                  amount: expense.amount,
                  ondelete: () => confirmDelete(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ExpenseHome extends StatelessWidget {
  final String title;
  final DateTime? date;
  final double amount;
  final VoidCallback ondelete;

  const ExpenseHome({
    super.key,
    required this.title,
    required this.date,
    required this.amount,
    required this.ondelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 20,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(title),
                Text(date.toString()),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue),
            ),
            child: Text(
              "Rs. ${amount.toStringAsFixed(2)}",
            ),
          ),
          IconButton(
            onPressed: ondelete,
            icon: const Icon(
              Icons.delete,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}