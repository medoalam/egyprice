import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import '../../models/app_models.dart';
import '../../services/mock_data_service.dart';
import 'investment_details_page.dart';
import 'widgets/investment_item_tile.dart';

class InvestmentPage extends StatefulWidget {
  const InvestmentPage({super.key});

  @override
  State<InvestmentPage> createState() => _InvestmentPageState();
}

class _InvestmentPageState extends State<InvestmentPage> {
  late Future<List<InvestmentItem>> _investmentsFuture;

  @override
  void initState() {
    super.initState();
    _investmentsFuture = MockDataService.fetchInvestments();
  }

  Future<void> _onRefresh() async {
    // Placeholder force-refresh API call for investment feed.
    final data = await MockDataService.fetchInvestments();
    if (!mounted) return;
    setState(() {
      _investmentsFuture = Future.value(data);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Investment Opportunities')),
      body: FutureBuilder<List<InvestmentItem>>(
        future: _investmentsFuture,
        builder: (context, snapshot) {
          final items = snapshot.data ?? const <InvestmentItem>[];

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: items.length + 2,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return const AdBanner(adUnitId: AdMobConfig.sectionBannerUnit);
                }
                if (index == items.length + 1) {
                  return const AdBanner(adUnitId: AdMobConfig.newsNativeUnit);
                }

                final item = items[index - 1];
                return InvestmentItemTile(
                  item: item,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => InvestmentDetailsPage(item: item)),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
