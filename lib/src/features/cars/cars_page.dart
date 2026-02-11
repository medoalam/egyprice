import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import '../../models/app_models.dart';
import '../../services/mock_data_service.dart';
import 'car_details_page.dart';
import 'widgets/car_brand_section.dart';

class CarsPage extends StatefulWidget {
  const CarsPage({super.key});

  @override
  State<CarsPage> createState() => _CarsPageState();
}

class _CarsPageState extends State<CarsPage> {
  late Future<List<CarItem>> _carsFuture;

  @override
  void initState() {
    super.initState();
    _carsFuture = MockDataService.fetchLatestCars();
  }

  Future<void> _onRefresh() async {
    // Placeholder API refresh call.
    final cars = await MockDataService.fetchLatestCars();
    if (!mounted) return;
    setState(() {
      _carsFuture = Future.value(cars);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cars (Latest 5 Years)')),
      body: FutureBuilder<List<CarItem>>(
        future: _carsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final cars = snapshot.data ?? const <CarItem>[];
          final grouped = _groupByBrand(cars);
          final brands = grouped.keys.toList()..sort();

          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: brands.length + 2,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return const AdBanner(adUnitId: AdMobConfig.sectionBannerUnit);
                }

                if (index == brands.length + 1) {
                  return const AdBanner(adUnitId: AdMobConfig.newsNativeUnit);
                }

                final brand = brands[index - 1];
                final brandCars = grouped[brand] ?? const <CarItem>[];
                return CarBrandSection(
                  brand: brand,
                  cars: brandCars,
                  onCarTap: (car) => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => CarDetailsPage(car: car)),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Map<String, List<CarItem>> _groupByBrand(List<CarItem> cars) {
    final map = <String, List<CarItem>>{};
    for (final car in cars) {
      map.putIfAbsent(car.brand, () => <CarItem>[]).add(car);
    }
    for (final entry in map.entries) {
      entry.value.sort((a, b) => b.year.compareTo(a.year));
    }
    return map;
  }
}
