import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/tool_number_field.dart';

class ProjectManagerAiScreen extends StatefulWidget {
  const ProjectManagerAiScreen({super.key});

  @override
  State<ProjectManagerAiScreen> createState() => _ProjectManagerAiScreenState();
}

class _ProjectManagerAiScreenState extends State<ProjectManagerAiScreen> {
  final _formKey = GlobalKey<FormState>();
  final _startup = TextEditingController();
  final _monthlyRevenue = TextEditingController();
  final _monthlyCost = TextEditingController();
  String? _result;

  @override
  void dispose() {
    _startup.dispose();
    _monthlyRevenue.dispose();
    _monthlyCost.dispose();
    super.dispose();
  }

  void _study() {
    if (!_formKey.currentState!.validate()) return;
    final startup = double.parse(_startup.text);
    final net = double.parse(_monthlyRevenue.text) - double.parse(_monthlyCost.text);
    final months = startup / (net <= 0 ? 1 : net);
    setState(() => _result = 'Estimated break-even: ${months.toStringAsFixed(1)} months');
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Project Manager AI')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Form(
            key: _formKey,
            child: Column(children: [
              ToolNumberField(controller: _startup, label: 'Startup cost (EGP)'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _monthlyRevenue, label: 'Monthly revenue (EGP)'),
              const SizedBox(height: 12),
              ToolNumberField(controller: _monthlyCost, label: 'Monthly costs (EGP)'),
              const SizedBox(height: 12),
              FilledButton(onPressed: _study, child: const Text('Run Feasibility')),
            ]),
          ),
          if (_result != null) Card(child: ListTile(title: Text(_result!))),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ]),
      );
}
