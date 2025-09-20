import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:budget_subscription_template/services/storage_service.dart';
import 'package:budget_subscription_template/models/transaction_model.dart';
import 'package:budget_subscription_template/models/subscription_model.dart';

class BudgetProvider extends ChangeNotifier {
  final StorageService storage;
  final _uuid = Uuid();

  List<TransactionModel> transactions = [];
  List<SubscriptionModel> subscriptions = [];

  BudgetProvider(this.storage) {
    transactions = storage.loadTransactions();
    subscriptions = storage.loadSubscriptions();
  }

  double get totalIncome => transactions.where((t) => t.isIncome).fold(0.0, (p, n) => p + n.amount);
  double get totalExpense => transactions.where((t) => !t.isIncome).fold(0.0, (p, n) => p + n.amount);
  double get balance => totalIncome - totalExpense;
  double get subscriptionMonthly => subscriptions.where((s) => s.active).fold(0.0, (p, n) => p + n.price);

  Future<void> addTransaction(TransactionModel t) async {
    transactions.add(t);
    await storage.saveTransactions(transactions);
    notifyListeners();
  }

  Future<void> removeTransaction(String id) async {
    transactions.removeWhere((t) => t.id == id);
    await storage.saveTransactions(transactions);
    notifyListeners();
  }

  Future<void> addSubscription(SubscriptionModel s) async {
    subscriptions.add(s);
    await storage.saveSubscriptions(subscriptions);
    notifyListeners();
  }

  Future<void> removeSubscription(String id) async {
    subscriptions.removeWhere((s) => s.id == id);
    await storage.saveSubscriptions(subscriptions);
    notifyListeners();
  }
}
