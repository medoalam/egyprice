import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import '../../models/app_models.dart';

class InvestmentDetailsPage extends StatelessWidget {
  const InvestmentDetailsPage({
    required this.item,
    super.key,
  });

  final InvestmentItem item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(item.type, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text('Current Price: EGP ${item.currentPrice.toStringAsFixed(2)}'),
          Text('Returns: ${item.returnsPercent.toStringAsFixed(2)}%'),
          Text('Minimum Investment: EGP ${item.minimumInvestment.toStringAsFixed(0)}'),
          Text('Risk Level: ${item.riskLevel}'),
          const SizedBox(height: 12),
          if (item.shariaCompliant)
            const Chip(
              label: Text('Sharia-compliant'),
              avatar: Icon(Icons.check_circle, size: 16),
            ),
          const SizedBox(height: 12),
          Text(item.description),
          const SizedBox(height: 16),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ],
      ),
    );
  }
}
