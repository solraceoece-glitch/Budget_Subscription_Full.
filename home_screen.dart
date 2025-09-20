import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:budget_subscription_template/providers/budget_provider.dart';
import 'package:budget_subscription_template/screens/add_transaction_screen.dart';
import 'package:budget_subscription_template/screens/add_subscription_screen.dart';
import 'package:budget_subscription_template/widgets/summary_card.dart';
import 'package:budget_subscription_template/widgets/subscription_list.dart';
import 'package:budget_subscription_template/widgets/transaction_list.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<BudgetProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Budget & Subs')),
      body: RefreshIndicator(
        onRefresh: () async {},
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SummaryCard(),
              SizedBox(height: 16),
              Text('Subscriptions', style: Theme.of(context).textTheme.titleMedium),
              SubscriptionList(),
              SizedBox(height: 16),
              Text('Recent Transactions', style: Theme.of(context).textTheme.titleMedium),
              TransactionList(),
            ],
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.extended(
            heroTag: 'tx',
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddTransactionScreen())),
            label: Text('Add Tx'),
            icon: Icon(Icons.add),
          ),
          SizedBox(height: 8),
          FloatingActionButton.extended(
            heroTag: 'sub',
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddSubscriptionScreen())),
            label: Text('Add Sub'),
            icon: Icon(Icons.subscriptions),
          ),
        ],
      ),
    );
  }
}
