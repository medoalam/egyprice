import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import '../../models/app_models.dart';

class NewsDetailsPage extends StatelessWidget {
  const NewsDetailsPage({
    required this.item,
    super.key,
  });

  final NewsItem item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('News Details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(item.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text('Category: ${item.category}'),
          Text('Source: ${item.source}'),
          Text('Published: ${item.timestamp}'),
          const SizedBox(height: 12),
          Text(
            'This is placeholder detailed content for the selected news item. '
            'Connect your backend news API here to load full article body, images, and external links.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ],
      ),
    );
  }
}
