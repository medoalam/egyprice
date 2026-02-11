import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class DebtMergerScreen extends StatefulWidget {
  const DebtMergerScreen({super.key});

  @override
  State<DebtMergerScreen> createState() => _DebtMergerScreenState();
}

class _DebtMergerScreenState extends State<DebtMergerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _totalDebt = TextEditingController();
  final _monthlyPayment = TextEditingController();
  double? _months;

  @override
  void dispose() {
    _totalDebt.dispose();
    _monthlyPayment.dispose();
    super.dispose();
  }

  void _plan() {
    if (!_formKey.currentState!.validate()) return;
    final debt = double.parse(_totalDebt.text);
    final payment = double.parse(_monthlyPayment.text);
    setState(() => _months = debt / payment);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Debt Merger')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Form(
            key: _formKey,
            child: Column(children: [
              ToolNumberField(controller: _totalDebt, label: 'Total debts (EGP)'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _monthlyPayment, label: 'Monthly payment plan'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _plan, child: const Text('Build Plan')),
            ]),
          ),
          if (_months != null)
            Card(child: ListTile(title: Text('Estimated payoff: ${_months!.toStringAsFixed(1)} months'))),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ]),
      );
}
