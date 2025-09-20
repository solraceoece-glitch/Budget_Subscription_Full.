import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:budget_subscription_template/providers/budget_provider.dart';

class SummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<BudgetProvider>(context);
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              children: [
                Text('Balance', style: Theme.of(context).textTheme.labelLarge),
                SizedBox(height: 8),
                Text('\$${prov.balance.toStringAsFixed(2)}', style: Theme.of(context).textTheme.headlineSmall),
              ],
            ),
            Column(
              children: [
                Text('Monthly Subs', style: Theme.of(context).textTheme.labelLarge),
                SizedBox(height: 8),
                Text('\$${prov.subscriptionMonthly.toStringAsFixed(2)}', style: Theme.of(context).textTheme.headlineSmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
