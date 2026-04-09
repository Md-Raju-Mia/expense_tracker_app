import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../database/db_helper.dart';

class ExpenseProvider with ChangeNotifier {
  List<Expense> _expenses = [];

  List<Expense> get expenses => [..._expenses];

  double get totalIncome => _expenses
      .where((e) => e.isIncome)
      .fold(0.0, (sum, item) => sum + item.amount);

  double get totalExpense => _expenses
      .where((e) => !e.isIncome)
      .fold(0.0, (sum, item) => sum + item.amount);

  double get balance => totalIncome - totalExpense;

  Future<void> fetchExpenses() async {
    _expenses = await DBHelper().getExpenses();
    notifyListeners();
  }

  Future<void> addExpense(Expense expense) async {
    await DBHelper().insertExpense(expense);
    await fetchExpenses();
  }

  Future<void> deleteExpense(int id) async {
    await DBHelper().deleteExpense(id);
    await fetchExpenses();
  }

  Map<ExpenseCategory, double> get categoryTotals {
    Map<ExpenseCategory, double> totals = {};
    for (var expense in _expenses) {
      if (!expense.isIncome) {
        totals.update(
          expense.category,
          (value) => value + expense.amount,
          ifAbsent: () => expense.amount,
        );
      }
    }
    return totals;
  }
}
