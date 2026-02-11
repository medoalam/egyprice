import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import '../../models/app_models.dart';
import '../../services/mock_data_service.dart';
import 'widgets/commodity_price_tile.dart';

class CommoditiesPage extends StatefulWidget {
  const CommoditiesPage({super.key});

  @override
  State<CommoditiesPage> createState() => _CommoditiesPageState();
}

class _CommoditiesPageState extends State<CommoditiesPage> {
  StreamSubscription<List<CommodityPriceItem>>? _subscription;
  List<CommodityPriceItem> _items = const <CommodityPriceItem>[];
  bool _isLoading = true;
  DateTime? _lastDailyUpdate;

  @override
  void initState() {
    super.initState();
    _loadInitial();
    _subscription = MockDataService.dailyCommoditiesStream().listen((data) {
      if (!mounted) return;
      setState(() {
        _items = data;
        _isLoading = false;
        _lastDailyUpdate = DateTime.now();
      });
    });
  }

  Future<void> _loadInitial() async {
    final data = await MockDataService.fetchCommoditiesPrices();
    if (!mounted) return;
    setState(() {
      _items = data;
      _isLoading = false;
      _lastDailyUpdate = DateTime.now();
    });
  }

  Future<void> _onRefresh() async {
    // Placeholder: call force-refresh commodities API endpoint.
    final data = await MockDataService.fetchCommoditiesPrices();
    if (!mounted) return;
    setState(() {
      _items = data;
      _lastDailyUpdate = DateTime.now();
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lastUpdateText = _lastDailyUpdate == null
        ? 'No updates yet'
        : '${_lastDailyUpdate!.year}-${_lastDailyUpdate!.month.toString().padLeft(2, '0')}-${_lastDailyUpdate!.day.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Commodities in Egypt'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(40),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text('Auto-update: daily • Last update: $lastUpdateText'),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _items.length + 2,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return const AdBanner(adUnitId: AdMobConfig.sectionBannerUnit);
                  }

                  if (index == _items.length + 1) {
                    return const AdBanner(adUnitId: AdMobConfig.newsNativeUnit);
                  }

                  return CommodityPriceTile(item: _items[index - 1]);
                },
              ),
      ),
    );
  }
}
