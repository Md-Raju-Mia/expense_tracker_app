import 'package:flutter/material.dart';

enum ExpenseCategory {
  food(Icons.restaurant, Colors.orange),
  transport(Icons.directions_car, Colors.blue),
  entertainment(Icons.movie, Colors.purple),
  shopping(Icons.shopping_cart, Colors.pink),
  health(Icons.medical_services, Colors.red),
  others(Icons.more_horiz, Colors.grey),
  income(Icons.attach_money, Colors.green);

  const ExpenseCategory(this.icon, this.color);
  final IconData icon;
  final Color color;
}

class Expense {
  final int? id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseCategory category;
  final bool isIncome;

  Expense({
    this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    this.isIncome = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'date': date.toIso8601String(),
      'category': category.index,
      'isIncome': isIncome ? 1 : 0,
    };
  }

  factory Expense.fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      title: map['title'],
      amount: map['amount'],
      date: DateTime.parse(map['date']),
      category: ExpenseCategory.values[map['category']],
      isIncome: map['isIncome'] == 1,
    );
  }
}
