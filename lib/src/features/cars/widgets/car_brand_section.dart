import 'package:flutter/material.dart';

import '../../../models/app_models.dart';
import 'car_item_card.dart';

class CarBrandSection extends StatelessWidget {
  const CarBrandSection({
    required this.brand,
    required this.cars,
    required this.onCarTap,
    super.key,
  });

  final String brand;
  final List<CarItem> cars;
  final ValueChanged<CarItem> onCarTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 8),
          child: Text(
            brand,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        ...cars.map((car) => CarItemCard(car: car, onTap: () => onCarTap(car))),
      ],
    );
  }
}
