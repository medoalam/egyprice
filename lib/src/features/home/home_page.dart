import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import '../../models/app_models.dart';
import '../../services/mock_data_service.dart';
import 'widgets/price_ticker.dart';
import 'widgets/section_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final Future<List<EconomicIndicator>> _indicatorsFuture;
  late final Future<List<PricePoint>> _goldFuture;
  late final Future<List<PricePoint>> _usdFuture;
  late final Future<List<String>> _shortcutsFuture;

  @override
  void initState() {
    super.initState();
    _indicatorsFuture = MockDataService.fetchEconomicIndicators();
    _goldFuture = MockDataService.fetchGoldPrices();
    _usdFuture = MockDataService.fetchUsdEgpRates();
    _shortcutsFuture = MockDataService.fetchShortcutGroups();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EgyPrice Home'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          SectionCard(
            title: 'Live Price Ticker (Metals • Currencies • Commodities)',
            child: StreamBuilder<List<PricePoint>>(
              stream: MockDataService.liveTickerStream(),
              builder: (context, snapshot) {
                return PriceTicker(items: snapshot.data ?? const <PricePoint>[]);
              },
            ),
          ),
          const AdBanner(adUnitId: AdMobConfig.homeBannerUnit),
          SectionCard(
            title: 'Economic Indicators - Egypt',
            child: FutureBuilder<List<EconomicIndicator>>(
              future: _indicatorsFuture,
              builder: (context, snapshot) {
                final indicators = snapshot.data ?? const <EconomicIndicator>[];
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: indicators
                      .map(
                        (item) => Chip(
                          label: Text('${item.title}: ${item.value} (${item.trend})'),
                        ),
                      )
                      .toList(),
                );
              },
            ),
          ),
          SectionCard(
            title: 'Gold Prices by Carat',
            child: FutureBuilder<List<PricePoint>>(
              future: _goldFuture,
              builder: (context, snapshot) {
                final goldItems = snapshot.data ?? const <PricePoint>[];
                return Column(
                  children: goldItems
                      .map(
                        (item) => ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          title: Text('${item.name} Gold'),
                          trailing: Text('${item.price} ${item.unit}'),
                        ),
                      )
                      .toList(),
                );
              },
            ),
          ),
          SectionCard(
            title: 'USD to EGP Rates',
            child: FutureBuilder<List<PricePoint>>(
              future: _usdFuture,
              builder: (context, snapshot) {
                final rates = snapshot.data ?? const <PricePoint>[];
                final gap = rates.length < 2 ? 0.0 : ((rates[1].price - rates[0].price) / rates[0].price) * 100;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...rates.map(
                      (rate) => ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(rate.name),
                        trailing: Text('${rate.price} ${rate.unit}'),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text('Gap: ${gap.toStringAsFixed(2)}%'),
                  ],
                );
              },
            ),
          ),
          SectionCard(
            title: 'Shortcuts',
            child: FutureBuilder<List<String>>(
              future: _shortcutsFuture,
              builder: (context, snapshot) {
                final items = snapshot.data ?? const <String>[];
                return GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.8,
                  ),
                  itemBuilder: (_, index) {
                    final item = items[index];
                    return _ShortcutTile(label: item, icon: _iconFor(item));
                  },
                );
              },
            ),
          ),
          const AdBanner(adUnitId: AdMobConfig.sectionBannerUnit),
          SectionCard(
            title: 'Latest News (15 items, auto-refresh every 5 seconds)',
            child: StreamBuilder<List<NewsItem>>(
              stream: MockDataService.liveNewsStream(),
              builder: (context, snapshot) {
                final news = snapshot.data ?? const <NewsItem>[];
                return Column(
                  children: [
                    ...news.map(
                      (item) => ListTile(
                        dense: true,
                        contentPadding: EdgeInsets.zero,
                        title: Text(item.title),
                        subtitle: Text('${item.category} • ${item.source}'),
                        trailing: Text('${item.timestamp.hour}:${item.timestamp.minute.toString().padLeft(2, '0')}'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
                  ],
                );
              },
            ),
          ),
          SectionCard(
            title: 'AdMob IDs Used',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: AdMobConfig.allIds
                  .map((id) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text('• $id'),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  IconData _iconFor(String label) {
    switch (label) {
      case 'Metals':
        return Icons.monetization_on;
      case 'Commodities':
        return Icons.agriculture;
      case 'Investment':
        return Icons.stacked_line_chart;
      case 'Cars':
        return Icons.directions_car;
      case 'Tools':
        return Icons.build;
      default:
        return Icons.widgets;
    }
  }
}

class _ShortcutTile extends StatelessWidget {
  const _ShortcutTile({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon),
          const SizedBox(height: 6),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
