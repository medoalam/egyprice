import 'package:flutter/material.dart';

import '../../../models/app_models.dart';

class InvestmentItemTile extends StatelessWidget {
  const InvestmentItemTile({
    required this.item,
    required this.onTap,
    super.key,
  });

  final InvestmentItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          child: Text(item.type.substring(0, 1)),
        ),
        title: Text(item.name),
        subtitle: Text('${item.type} • Return ${item.returnsPercent.toStringAsFixed(1)}%'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('EGP ${item.currentPrice.toStringAsFixed(2)}'),
            if (item.shariaCompliant)
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Chip(label: Text('Sharia')),
              ),
          ],
        ),
      ),
    );
  }
}
