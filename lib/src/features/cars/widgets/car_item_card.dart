import 'package:flutter/material.dart';

import '../../../models/app_models.dart';

class CarItemCard extends StatelessWidget {
  const CarItemCard({
    required this.car,
    required this.onTap,
    super.key,
  });

  final CarItem car;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                car.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.image_not_supported)),
              ),
            ),
            ListTile(
              title: Text('${car.model} ${car.year}'),
              subtitle: Text(car.price),
            ),
          ],
        ),
      ),
    );
  }
}
