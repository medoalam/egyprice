import 'package:flutter/material.dart';

import '../../../models/app_models.dart';

class NewsItemTile extends StatelessWidget {
  const NewsItemTile({
    required this.item,
    required this.onTap,
    super.key,
  });

  final NewsItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          child: Text(item.category.substring(0, 1)),
        ),
        title: Text(item.title),
        subtitle: Text('${item.category} • ${item.source}'),
        trailing: Text(
          '${item.timestamp.hour.toString().padLeft(2, '0')}:${item.timestamp.minute.toString().padLeft(2, '0')}',
        ),
      ),
    );
  }
}
