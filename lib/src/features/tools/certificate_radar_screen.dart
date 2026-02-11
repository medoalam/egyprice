import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class CertificateRadarScreen extends StatefulWidget {
  const CertificateRadarScreen({super.key});

  @override
  State<CertificateRadarScreen> createState() => _CertificateRadarScreenState();
}

class _CertificateRadarScreenState extends State<CertificateRadarScreen> {
  final _formKey = GlobalKey<FormState>();
  final _certReturn = TextEditingController();
  final _inflation = TextEditingController();
  double? _real;

  @override
  void dispose() {
    _certReturn.dispose();
    _inflation.dispose();
    super.dispose();
  }

  void _calc() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _real = double.parse(_certReturn.text) - double.parse(_inflation.text));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Certificate Radar')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Form(
            key: _formKey,
            child: Column(children: [
              ToolNumberField(controller: _certReturn, label: 'Certificate return %'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _inflation, label: 'Inflation %'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _calc, child: const Text('Calculate')),
            ]),
          ),
          if (_real != null) Card(child: ListTile(title: Text('Real return: ${_real!.toStringAsFixed(2)}%'))),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ]),
      );
}
