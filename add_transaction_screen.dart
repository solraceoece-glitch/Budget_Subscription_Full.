import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:budget_subscription_template/models/transaction_model.dart';
import 'package:budget_subscription_template/providers/budget_provider.dart';

class AddTransactionScreen extends StatefulWidget {
  @override
  _AddTransactionScreenState createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  String title = '';
  double amount = 0;
  bool isIncome = false;

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<BudgetProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('Add Transaction')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Title'),
                onSaved: (v) => title = v ?? '',
                validator: (v) => (v==null||v.isEmpty) ? 'Required' : null,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                onSaved: (v) => amount = double.tryParse(v ?? '0') ?? 0,
                validator: (v) => (v==null||v.isEmpty) ? 'Required' : null,
              ),
              SwitchListTile(
                title: Text('Is Income?'),
                value: isIncome,
                onChanged: (val) => setState(()=> isIncome = val),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    _formKey.currentState?.save();
                    final t = TransactionModel(
                      id: Uuid().v4(),
                      title: title,
                      amount: amount,
                      date: DateTime.now(),
                      category: 'General',
                      isIncome: isIncome,
                    );
                    await prov.addTransaction(t);
                    Navigator.pop(context);
                  }
                },
                child: Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
