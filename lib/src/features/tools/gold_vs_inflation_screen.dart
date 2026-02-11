import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class GoldVsInflationScreen extends StatefulWidget {
  const GoldVsInflationScreen({super.key});

  @override
  State<GoldVsInflationScreen> createState() => _GoldVsInflationScreenState();
}

class _GoldVsInflationScreenState extends State<GoldVsInflationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _goldGrowth = TextEditingController();
  final _inflation = TextEditingController();
  double? _edge;

  @override
  void dispose() {
    _goldGrowth.dispose();
    _inflation.dispose();
    super.dispose();
  }

  void _calc() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _edge = double.parse(_goldGrowth.text) - double.parse(_inflation.text));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gold vs Inflation')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Form(
          key: _formKey,
          child: Column(children: [
            ToolNumberField(controller: _goldGrowth, label: 'Gold annual growth %'),
            const SizedBox(height: 12),
            ToolNumberField(controller: _inflation, label: 'Inflation %'),
            const SizedBox(height: 12),
            FilledButton(onPressed: _calc, child: const Text('Compare')),
          ]),
        ),
        if (_edge != null) Card(child: ListTile(title: Text('Gold edge: ${_edge!.toStringAsFixed(2)}%'))),
        const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
      ]),
    );
  }
}
