import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import '../../models/app_models.dart';
import '../../services/mock_data_service.dart';
import 'news_details_page.dart';
import 'widgets/news_item_tile.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  StreamSubscription<List<NewsItem>>? _subscription;
  List<NewsItem> _news = const <NewsItem>[];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInitial();
    _subscription = MockDataService.liveNewsStream().listen((items) {
      if (!mounted) return;
      setState(() {
        _news = _sortNewestFirst(items);
        _isLoading = false;
      });
    });
  }

  Future<void> _loadInitial() async {
    final items = await MockDataService.fetchLatestNews();
    if (!mounted) return;
    setState(() {
      _news = _sortNewestFirst(items);
      _isLoading = false;
    });
  }

  Future<void> _onRefresh() async {
    // Placeholder: force refresh news API endpoint.
    final items = await MockDataService.fetchLatestNews();
    if (!mounted) return;
    setState(() {
      _news = _sortNewestFirst(items);
    });
  }

  List<NewsItem> _sortNewestFirst(List<NewsItem> items) {
    final sorted = List<NewsItem>.from(items);
    sorted.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return sorted;
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Latest News')),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: _news.length + 2,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return const AdBanner(adUnitId: AdMobConfig.sectionBannerUnit);
                  }
                  if (index == _news.length + 1) {
                    return const AdBanner(adUnitId: AdMobConfig.newsNativeUnit);
                  }

                  final item = _news[index - 1];
                  return NewsItemTile(
                    item: item,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => NewsDetailsPage(item: item)),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
