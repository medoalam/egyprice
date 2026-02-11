import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'budget_savior_screen.dart';
import 'car_valuator_screen.dart';
import 'certificate_radar_screen.dart';
import 'debt_merger_screen.dart';
import 'freelance_planner_screen.dart';
import 'gold_vs_inflation_screen.dart';
import 'loan_ai_doctor_screen.dart';
import 'marriage_planner_screen.dart';
import 'project_manager_ai_screen.dart';
import 'property_analyzer_screen.dart';
import 'real_profit_radar_screen.dart';
import 'widgets/tool_card.dart';
import 'zakat_calculator_screen.dart';

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tools = <_ToolEntry>[
      _ToolEntry('Zakat Calculator', Icons.mosque, const ZakatCalculatorScreen()),
      _ToolEntry('Real Profit Radar', Icons.radar, const RealProfitRadarScreen()),
      _ToolEntry('Gold vs Inflation', Icons.currency_exchange, const GoldVsInflationScreen()),
      _ToolEntry('Freelance Planner', Icons.schedule, const FreelancePlannerScreen()),
      _ToolEntry('Loan AI Doctor', Icons.health_and_safety, const LoanAiDoctorScreen()),
      _ToolEntry('Property Analyzer', Icons.home_work, const PropertyAnalyzerScreen()),
      _ToolEntry('Car Valuator', Icons.directions_car, const CarValuatorScreen()),
      _ToolEntry('Project Manager AI', Icons.analytics, const ProjectManagerAiScreen()),
      _ToolEntry('Marriage Planner', Icons.favorite, const MarriagePlannerScreen()),
      _ToolEntry('Certificate Radar', Icons.workspace_premium, const CertificateRadarScreen()),
      _ToolEntry('Budget Savior', Icons.savings, const BudgetSaviorScreen()),
      _ToolEntry('Debt Merger', Icons.account_balance, const DebtMergerScreen()),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Tools')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const AdBanner(adUnitId: AdMobConfig.sectionBannerUnit),
          GridView.builder(
            itemCount: tools.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.25,
            ),
            itemBuilder: (context, index) {
              final tool = tools[index];
              return ToolCard(
                title: tool.title,
                icon: tool.icon,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => tool.screen),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          const AdBanner(adUnitId: AdMobConfig.newsNativeUnit),
        ],
      ),
    );
  }
}

class _ToolEntry {
  const _ToolEntry(this.title, this.icon, this.screen);

  final String title;
  final IconData icon;
  final Widget screen;
}
