import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import '../../models/app_models.dart';
import '../../services/mock_data_service.dart';
import 'widgets/metal_price_tile.dart';

class MetalsPage extends StatefulWidget {
  const MetalsPage({super.key});

  @override
  State<MetalsPage> createState() => _MetalsPageState();
}

class _MetalsPageState extends State<MetalsPage> {
  StreamSubscription<List<MetalPriceItem>>? _subscription;
  List<MetalPriceItem> _metals = const <MetalPriceItem>[];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInitial();
    _subscription = MockDataService.liveMetalsStream().listen((data) {
      if (!mounted) return;
      setState(() {
        _metals = data;
        _isLoading = false;
      });
    });
  }

  Future<void> _loadInitial() async {
    final data = await MockDataService.fetchMetalsPrices();
    if (!mounted) return;
    setState(() {
      _metals = data;
      _isLoading = false;
    });
  }

  Future<void> _onRefresh() async {
    // Placeholder: call refresh API endpoint.
    final data = await MockDataService.fetchMetalsPrices();
    if (!mounted) return;
    setState(() {
      _metals = data;
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Metals in Egypt'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(24),
          child: Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text('Live prices update every 5 seconds'),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _metals.length + 2,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return const AdBanner(adUnitId: AdMobConfig.sectionBannerUnit);
                  }

                  if (index == _metals.length + 1) {
                    return const AdBanner(adUnitId: AdMobConfig.newsNativeUnit);
                  }

                  final item = _metals[index - 1];
                  return MetalPriceTile(item: item);
                },
              ),
      ),
    );
  }
}
