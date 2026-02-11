import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class PropertyAnalyzerScreen extends StatefulWidget {
  const PropertyAnalyzerScreen({super.key});

  @override
  State<PropertyAnalyzerScreen> createState() => _PropertyAnalyzerScreenState();
}

class _PropertyAnalyzerScreenState extends State<PropertyAnalyzerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _buyPrice = TextEditingController();
  final _rentAnnual = TextEditingController();
  final _installmentAnnual = TextEditingController();
  String? _recommendation;

  @override
  void dispose() {
    _buyPrice.dispose();
    _rentAnnual.dispose();
    _installmentAnnual.dispose();
    super.dispose();
  }

  void _analyze() {
    if (!_formKey.currentState!.validate()) return;
    final buy = double.parse(_buyPrice.text);
    final rent = double.parse(_rentAnnual.text) * 10;
    final inst = double.parse(_installmentAnnual.text) * 10;
    final min = [buy, rent, inst].reduce((a, b) => a < b ? a : b);
    setState(() {
      _recommendation = min == buy ? 'Buy' : min == rent ? 'Rent' : 'Installments';
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Property Analyzer')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Form(
            key: _formKey,
            child: Column(children: [
              ToolNumberField(controller: _buyPrice, label: 'Buy price (EGP)'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _rentAnnual, label: 'Annual rent (EGP)'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _installmentAnnual, label: 'Annual installment (EGP)'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _analyze, child: const Text('Analyze')),
            ]),
          ),
          if (_recommendation != null) Card(child: ListTile(title: Text('Suggested option: $_recommendation'))),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ]),
      );
}
