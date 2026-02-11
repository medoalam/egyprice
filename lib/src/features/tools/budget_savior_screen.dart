import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class BudgetSaviorScreen extends StatefulWidget {
  const BudgetSaviorScreen({super.key});

  @override
  State<BudgetSaviorScreen> createState() => _BudgetSaviorScreenState();
}

class _BudgetSaviorScreenState extends State<BudgetSaviorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _oldPrice = TextEditingController();
  final _newPrice = TextEditingController();
  double? _jump;

  @override
  void dispose() {
    _oldPrice.dispose();
    _newPrice.dispose();
    super.dispose();
  }

  void _detect() {
    if (!_formKey.currentState!.validate()) return;
    final oldP = double.parse(_oldPrice.text);
    final newP = double.parse(_newPrice.text);
    setState(() => _jump = ((newP - oldP) / oldP) * 100);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Budget Savior')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Form(
            key: _formKey,
            child: Column(children: [
              ToolNumberField(controller: _oldPrice, label: 'Old price'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _newPrice, label: 'New price'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _detect, child: const Text('Detect Jump')),
            ]),
          ),
          if (_jump != null) Card(child: ListTile(title: Text('Price jump: ${_jump!.toStringAsFixed(2)}%'))),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ]),
      );
}
