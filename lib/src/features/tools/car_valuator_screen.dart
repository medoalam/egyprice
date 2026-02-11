import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class CarValuatorScreen extends StatefulWidget {
  const CarValuatorScreen({super.key});

  @override
  State<CarValuatorScreen> createState() => _CarValuatorScreenState();
}

class _CarValuatorScreenState extends State<CarValuatorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _depreciation = TextEditingController(text: '12');
  double? _nextYear;

  @override
  void dispose() {
    _current.dispose();
    _depreciation.dispose();
    super.dispose();
  }

  void _predict() {
    if (!_formKey.currentState!.validate()) return;
    final value = double.parse(_current.text);
    final rate = double.parse(_depreciation.text) / 100;
    setState(() => _nextYear = value * (1 - rate));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Car Valuator')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Form(
            key: _formKey,
            child: Column(children: [
              ToolNumberField(controller: _current, label: 'Current price (EGP)'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _depreciation, label: 'Depreciation %'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _predict, child: const Text('Predict')),
            ]),
          ),
          if (_nextYear != null) Card(child: ListTile(title: Text('Estimated next year: ${_nextYear!.toStringAsFixed(2)} EGP'))),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ]),
      );
}
