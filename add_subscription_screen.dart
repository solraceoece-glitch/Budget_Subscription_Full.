import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:budget_subscription_template/models/subscription_model.dart';
import 'package:budget_subscription_template/providers/budget_provider.dart';

class AddSubscriptionScreen extends StatefulWidget {
  @override
  _AddSubscriptionScreenState createState() => _AddSubscriptionScreenState();
}

class _AddSubscriptionScreenState extends State<AddSubscriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  double price = 0;
  String cycle = 'Monthly';
  DateTime nextDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<BudgetProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Add Subscription')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Name'),
                onSaved: (v) => name = v ?? '',
                validator: (v) => (v==null||v.isEmpty) ? 'Required' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                onSaved: (v) => price = double.tryParse(v ?? '0') ?? 0,
                validator: (v) => (v==null||v.isEmpty) ? 'Required' : null,
              ),
              DropdownButtonFormField<String>(
                value: cycle,
                items: ['Monthly', 'Yearly', 'Weekly'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(()=> cycle = v ?? 'Monthly'),
                decoration: InputDecoration(labelText: 'Billing Cycle'),
              ),
              SizedBox(height: 12),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    _formKey.currentState?.save();
                    final s = SubscriptionModel(
                      id: Uuid().v4(),
                      name: name,
                      price: price,
                      billingCycle: cycle,
                      nextBillingDate: nextDate,
                    );
                    await prov.addSubscription(s);
                    Navigator.pop(context);
                  }
                },
                child: Text('Save'),
              )
            ],
          ),
        ),
      ),
    );
  }
}
