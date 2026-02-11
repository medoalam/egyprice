import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class MarriagePlannerScreen extends StatefulWidget {
  const MarriagePlannerScreen({super.key});

  @override
  State<MarriagePlannerScreen> createState() => _MarriagePlannerScreenState();
}

class _MarriagePlannerScreenState extends State<MarriagePlannerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _budget = TextEditingController();
  String? _plan;

  @override
  void dispose() {
    _budget.dispose();
    super.dispose();
  }

  void _allocate() {
    if (!_formKey.currentState!.validate()) return;
    final b = double.parse(_budget.text);
    setState(() {
      _plan = 'Housing: ${(b * 0.4).toStringAsFixed(0)} | Ceremony: ${(b * 0.3).toStringAsFixed(0)} | Furniture: ${(b * 0.2).toStringAsFixed(0)} | Emergency: ${(b * 0.1).toStringAsFixed(0)}';
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Marriage Planner')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Form(
            key: _formKey,
            child: Column(children: [
              ToolNumberField(controller: _budget, label: 'Total budget (EGP)'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _allocate, child: const Text('Allocate Budget')),
            ]),
          ),
          if (_plan != null) Card(child: ListTile(title: Text(_plan!))),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ]),
      );
}
