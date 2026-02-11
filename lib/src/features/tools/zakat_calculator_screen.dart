import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class ZakatCalculatorScreen extends StatefulWidget {
  const ZakatCalculatorScreen({super.key});

  @override
  State<ZakatCalculatorScreen> createState() => _ZakatCalculatorScreenState();
}

class _ZakatCalculatorScreenState extends State<ZakatCalculatorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _wealth = TextEditingController();
  final _goldPrice = TextEditingController(text: '5000');
  double? _nisab;
  double? _due;

  @override
  void dispose() {
    _wealth.dispose();
    _goldPrice.dispose();
    super.dispose();
  }

  void _calculate() {
    if (!_formKey.currentState!.validate()) return;
    final wealth = double.parse(_wealth.text);
    final goldPrice = double.parse(_goldPrice.text);
    final nisab = goldPrice * 85;
    setState(() {
      _nisab = nisab;
      _due = wealth >= nisab ? wealth * 0.025 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Zakat Calculator')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Form(
          key: _formKey,
          child: Column(children: [
            ToolNumberField(controller: _wealth, label: 'Total Wealth (EGP)'),
            const SizedBox(height: 12),
            ToolNumberField(controller: _goldPrice, label: 'Gold Gram Price (EGP)'),
            const SizedBox(height: 12),
            FilledButton(onPressed: _calculate, child: const Text('Calculate')),
          ]),
        ),
        if (_due != null)
          Card(
            child: ListTile(
              title: Text('Nisab: ${_nisab!.toStringAsFixed(2)} EGP'),
              subtitle: Text('Zakat due: ${_due!.toStringAsFixed(2)} EGP'),
            ),
          ),
        const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
      ]),
    );
  }
}
