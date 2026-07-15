import 'package:flutter/material.dart';
import '../models/expense_model.dart';

class AddExpenses extends StatefulWidget {
  const AddExpenses({super.key});

  @override
  State<AddExpenses> createState() => _AddExpensesState();
}

class _AddExpensesState extends State<AddExpenses> {
  final _titleControl = TextEditingController();
  final _amountControl = TextEditingController();

  DateTime? selectedDate;

  final _formKey = GlobalKey<FormState>();

  void showDate() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime(2023),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  void submitForm() {
    if (!(_formKey.currentState?.validate() ?? false) || selectedDate == null) {
      return;
    }

    final title = _titleControl.text;
    final amount = double.parse(_amountControl.text);

    final newExpense = ExpenseModel(
      title: title,
      amount: amount,
      date: selectedDate,
    );

    Navigator.pop(context, newExpense);
  }

  void resetForm() {
    _amountControl.clear();
    _titleControl.clear();
    _formKey.currentState?.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Expenses")),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            TextFormField(
              controller: _titleControl,
              decoration: const InputDecoration(labelText: "Enter the Title"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Title is Required";
                }
                return null;
              },
            ),
            TextFormField(
              controller: _amountControl,
              decoration: const InputDecoration(labelText: "Enter the Amount"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Amount is Required";
                }
                return null;
              },
            ),
            TextButton(onPressed: showDate, child: const Text("Select Date")),
            Text(
              selectedDate == null
                  ? "No Date Selected"
                  : selectedDate.toString().split(" ")[0],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: submitForm,
              child: const Text("Add Expense"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: resetForm, child: const Text("Reset")),
          ],
        ),
      ),
    );
  }
}
