import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import '../../models/app_models.dart';

class CarDetailsPage extends StatelessWidget {
  const CarDetailsPage({
    required this.car,
    super.key,
  });

  final CarItem car;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${car.brand} ${car.model}')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(
              car.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.image_not_supported)),
            ),
          ),
          const SizedBox(height: 12),
          Text(car.price, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 10),
          Text('Specifications: ${car.specs}'),
          const SizedBox(height: 10),
          Text('Source News: ${car.newsSource}'),
          const SizedBox(height: 12),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ],
      ),
    );
  }
}
