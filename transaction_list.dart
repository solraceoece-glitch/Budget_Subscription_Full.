import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:budget_subscription_template/providers/budget_provider.dart';
import 'package:intl/intl.dart';

class TransactionList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<BudgetProvider>(context);
    final tx = prov.transactions.reversed.take(6).toList();
    if (tx.isEmpty) return Text('No transactions yet');
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: tx.length,
      itemBuilder: (context, i) {
        final t = tx[i];
        return ListTile(
          title: Text(t.title),
          subtitle: Text(DateFormat.yMd().format(t.date)),
          trailing: Text((t.isIncome ? '+' : '-') + '\$${t.amount.toStringAsFixed(2)}'),
        );
      },
    );
  }
}
