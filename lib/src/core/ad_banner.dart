import 'package:flutter/material.dart';

class AdBanner extends StatelessWidget {
  const AdBanner({
    required this.adUnitId,
    super.key,
  });

  final String adUnitId;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      child: Center(
        child: Text(
          'AdMob Banner Placeholder\n$adUnitId',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
