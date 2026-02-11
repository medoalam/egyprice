import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class RealProfitRadarScreen extends StatefulWidget {
  const RealProfitRadarScreen({super.key});

  @override
  State<RealProfitRadarScreen> createState() => _RealProfitRadarScreenState();
}

class _RealProfitRadarScreenState extends State<RealProfitRadarScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nominal = TextEditingController();
  final _inflation = TextEditingController();
  final _devaluation = TextEditingController();
  double? _real;

  @override
  void dispose() {
    _nominal.dispose();
    _inflation.dispose();
    _devaluation.dispose();
    super.dispose();
  }

  void _calc() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _real = double.parse(_nominal.text) - double.parse(_inflation.text) - double.parse(_devaluation.text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Real Profit Radar')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Form(
          key: _formKey,
          child: Column(children: [
            ToolNumberField(controller: _nominal, label: 'Nominal Return %'),
            const SizedBox(height: 12),
            ToolNumberField(controller: _inflation, label: 'Inflation %'),
            const SizedBox(height: 12),
            ToolNumberField(controller: _devaluation, label: 'Currency Devaluation %'),
            const SizedBox(height: 12),
            FilledButton(onPressed: _calc, child: const Text('Calculate')),
          ]),
        ),
        if (_real != null) Card(child: ListTile(title: Text('Real Return: ${_real!.toStringAsFixed(2)}%'))),
        const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
      ]),
    );
  }
}
