import 'package:flutter/material.dart';

import '../../../models/app_models.dart';

class CommodityPriceTile extends StatelessWidget {
  const CommodityPriceTile({
    required this.item,
    super.key,
  });

  final CommodityPriceItem item;

  Color _changeColor() {
    if (item.change > 0) return Colors.green;
    if (item.change < 0) return Colors.red;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Text(item.icon)),
        title: Text(item.name),
        subtitle: Text('${item.category} • ${item.unit}'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(item.price.toStringAsFixed(2)),
            Text(
              '${item.change > 0 ? '+' : ''}${item.change.toStringAsFixed(2)}%',
              style: TextStyle(color: _changeColor()),
            ),
          ],
        ),
      ),
    );
  }
}
