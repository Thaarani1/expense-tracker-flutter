import 'package:flutter/material.dart';
import 'package:expense_tracker/screens/add_expenses.dart';
import 'package:expense_tracker/screens/expense_page.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:expense_tracker/models/expense_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  Hive.registerAdapter(ExpenseModelAdapter());

  await Hive.openBox<ExpenseModel>('expenses');

  runApp(const ExpenseTracker());
}

class ExpenseTracker extends StatelessWidget {
  const ExpenseTracker({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        "/": (context) => const ExpensePage(),
        "/add-expense": (context) => const AddExpenses(),
      },
    );
  }
}
