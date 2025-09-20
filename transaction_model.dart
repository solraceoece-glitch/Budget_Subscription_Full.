import 'dart:convert';

class TransactionModel {
  String id;
  String title;
  double amount;
  DateTime date;
  String category;
  bool isIncome;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
    required this.isIncome,
  });

  factory TransactionModel.fromMap(Map<String, dynamic> m) => TransactionModel(
    id: m['id'],
    title: m['title'],
    amount: (m['amount'] as num).toDouble(),
    date: DateTime.parse(m['date']),
    category: m['category'],
    isIncome: m['isIncome'] ?? false,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'amount': amount,
    'date': date.toIso8601String(),
    'category': category,
    'isIncome': isIncome,
  };

  String toJson() => json.encode(toMap());
  factory TransactionModel.fromJson(String s) => TransactionModel.fromMap(json.decode(s));
}
