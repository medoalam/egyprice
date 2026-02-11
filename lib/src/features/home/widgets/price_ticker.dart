import 'package:flutter/material.dart';

import '../../../models/app_models.dart';

class PriceTicker extends StatelessWidget {
  const PriceTicker({required this.items, super.key});

  final List<PricePoint> items;

  Color _changeColor(BuildContext context, double change) {
    if (change > 0) return Colors.green;
    if (change < 0) return Colors.red;
    return Theme.of(context).colorScheme.onSurface;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          final item = items[index];
          return TweenAnimationBuilder<double>(
            duration: const Duration(milliseconds: 700),
            tween: Tween<double>(begin: 0.95, end: 1),
            builder: (context, value, child) {
              return Transform.scale(scale: value, child: child);
            },
            child: Container(
              width: 190,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, style: Theme.of(context).textTheme.titleSmall),
                  const Spacer(),
                  Row(
                    children: [
                      Text('${item.price} ${item.unit}'),
                      const Spacer(),
                      Text(
                        '${item.change > 0 ? '+' : ''}${item.change}%',
                        style: TextStyle(color: _changeColor(context, item.change)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemCount: items.length,
      ),
    );
  }
}
