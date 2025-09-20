import 'dart:convert';

class SubscriptionModel {
  String id;
  String name;
  double price;
  String billingCycle; // monthly, yearly, etc
  DateTime nextBillingDate;
  bool active;

  SubscriptionModel({
    required this.id,
    required this.name,
    required this.price,
    required this.billingCycle,
    required this.nextBillingDate,
    this.active = true,
  });

  factory SubscriptionModel.fromMap(Map<String, dynamic> m) => SubscriptionModel(
    id: m['id'],
    name: m['name'],
    price: (m['price'] as num).toDouble(),
    billingCycle: m['billingCycle'],
    nextBillingDate: DateTime.parse(m['nextBillingDate']),
    active: m['active'] ?? true,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'price': price,
    'billingCycle': billingCycle,
    'nextBillingDate': nextBillingDate.toIso8601String(),
    'active': active,
  };

  String toJson() => json.encode(toMap());
  factory SubscriptionModel.fromJson(String s) => SubscriptionModel.fromMap(json.decode(s));
}
