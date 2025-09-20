import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:budget_subscription_template/models/transaction_model.dart';
import 'package:budget_subscription_template/models/subscription_model.dart';

class StorageService {
  static const String _txKey = 'transactions_v1';
  static const String _subsKey = 'subscriptions_v1';

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  List<TransactionModel> loadTransactions() {
    final s = _prefs.getStringList(_txKey) ?? [];
    return s.map((e) => TransactionModel.fromJson(e)).toList();
  }

  Future<void> saveTransactions(List<TransactionModel> items) async {
    final s = items.map((e) => e.toJson()).toList();
    await _prefs.setStringList(_txKey, s);
  }

  List<SubscriptionModel> loadSubscriptions() {
    final s = _prefs.getStringList(_subsKey) ?? [];
    return s.map((e) => SubscriptionModel.fromJson(e)).toList();
  }

  Future<void> saveSubscriptions(List<SubscriptionModel> items) async {
    final s = items.map((e) => e.toJson()).toList();
    await _prefs.setStringList(_subsKey, s);
  }
}
