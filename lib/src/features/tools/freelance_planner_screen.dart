import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class FreelancePlannerScreen extends StatefulWidget {
  const FreelancePlannerScreen({super.key});

  @override
  State<FreelancePlannerScreen> createState() => _FreelancePlannerScreenState();
}

class _FreelancePlannerScreenState extends State<FreelancePlannerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _targetIncome = TextEditingController();
  final _hours = TextEditingController();
  final _usdRate = TextEditingController(text: '50');
  double? _egpHour;
  double? _usdHour;

  @override
  void dispose() {
    _targetIncome.dispose();
    _hours.dispose();
    _usdRate.dispose();
    super.dispose();
  }

  void _calc() {
    if (!_formKey.currentState!.validate()) return;
    final egp = double.parse(_targetIncome.text) / double.parse(_hours.text);
    final usd = egp / double.parse(_usdRate.text);
    setState(() {
      _egpHour = egp;
      _usdHour = usd;
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Freelance Planner')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Form(
            key: _formKey,
            child: Column(children: [
              ToolNumberField(controller: _targetIncome, label: 'Monthly target income (EGP)'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _hours, label: 'Billable hours/month'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _usdRate, label: 'USD rate (EGP)'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _calc, child: const Text('Calculate')),
            ]),
          ),
          if (_egpHour != null)
            Card(
              child: ListTile(
                title: Text('Hourly: ${_egpHour!.toStringAsFixed(2)} EGP'),
                subtitle: Text('≈ ${_usdHour!.toStringAsFixed(2)} USD'),
              ),
            ),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ]),
      );
}
