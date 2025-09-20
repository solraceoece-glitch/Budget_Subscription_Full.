import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:budget_subscription_template/providers/budget_provider.dart';

class SubscriptionList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<BudgetProvider>(context);
    final subs = prov.subscriptions;
    if (subs.isEmpty) return Text('No subscriptions yet');
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: subs.length,
      itemBuilder: (context, i) {
        final s = subs[i];
        return Card(
          child: ListTile(
            title: Text(s.name),
            subtitle: Text('Next: ' + DateFormat.yMd().format(s.nextBillingDate)),
            trailing: Text('\$${s.price.toStringAsFixed(2)}'),
          ),
        );
      },
    );
  }
}
