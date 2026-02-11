import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class LoanAiDoctorScreen extends StatefulWidget {
  const LoanAiDoctorScreen({super.key});

  @override
  State<LoanAiDoctorScreen> createState() => _LoanAiDoctorScreenState();
}

class _LoanAiDoctorScreenState extends State<LoanAiDoctorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _principal = TextEditingController();
  final _rate = TextEditingController();
  final _months = TextEditingController();
  final _earlyPay = TextEditingController();
  double? _interestSaved;

  @override
  void dispose() {
    _principal.dispose();
    _rate.dispose();
    _months.dispose();
    _earlyPay.dispose();
    super.dispose();
  }

  void _analyze() {
    if (!_formKey.currentState!.validate()) return;
    final p = double.parse(_principal.text);
    final r = double.parse(_rate.text) / 100;
    final m = double.parse(_months.text);
    final e = double.parse(_earlyPay.text);
    final roughInterest = p * r * (m / 12);
    setState(() => _interestSaved = (e / p) * roughInterest);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Loan AI Doctor')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Form(
            key: _formKey,
            child: Column(children: [
              ToolNumberField(controller: _principal, label: 'Loan principal'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _rate, label: 'Annual interest %'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _months, label: 'Term months'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _earlyPay, label: 'Early repayment amount'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _analyze, child: const Text('Analyze')),
            ]),
          ),
          if (_interestSaved != null)
            Card(child: ListTile(title: Text('Estimated interest saved: ${_interestSaved!.toStringAsFixed(2)}'))),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ]),
      );
}
