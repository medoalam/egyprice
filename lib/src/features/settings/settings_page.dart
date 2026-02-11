import 'package:flutter/material.dart';

import '../../core/ad_banner.dart';
import '../../core/admob_config.dart';
import 'widgets/google_sign_in_tile.dart';
import 'widgets/settings_section_card.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({
    this.isDarkMode = false,
    this.onThemeChanged,
    super.key,
  });

  final bool isDarkMode;
  final ValueChanged<bool>? onThemeChanged;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late bool _darkMode;
  bool _notifications = true;
  bool _priceAlerts = true;
  bool _dailyDigest = false;
  String _language = 'English';

  @override
  void initState() {
    super.initState();
    _darkMode = widget.isDarkMode;
  }

  Future<void> _googleSignInPlaceholder() async {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Google Sign-In placeholder: integrate Firebase Auth/Google Sign-In SDK.')),
    );
  }

  void _onThemeToggle(bool value) {
    setState(() => _darkMode = value);
    widget.onThemeChanged?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                SettingsSectionCard(
                  title: 'Account',
                  child: GoogleSignInTile(onTap: _googleSignInPlaceholder),
                ),
                SettingsSectionCard(
                  title: 'Theme',
                  child: SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _darkMode,
                    title: const Text('Dark Mode'),
                    subtitle: Text(_darkMode ? 'Enabled' : 'Disabled'),
                    onChanged: _onThemeToggle,
                  ),
                ),
                SettingsSectionCard(
                  title: 'App Preferences',
                  child: Column(
                    children: [
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _notifications,
                        title: const Text('Breaking News Notifications'),
                        onChanged: (value) => setState(() => _notifications = value),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _priceAlerts,
                        title: const Text('Price Alert Preferences'),
                        onChanged: (value) => setState(() => _priceAlerts = value),
                      ),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _dailyDigest,
                        title: const Text('Daily Digest Summary'),
                        onChanged: (value) => setState(() => _dailyDigest = value),
                      ),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Language'),
                        subtitle: Text(_language),
                        trailing: DropdownButton<String>(
                          value: _language,
                          items: const [
                            DropdownMenuItem(value: 'English', child: Text('English')),
                            DropdownMenuItem(value: 'العربية', child: Text('العربية')),
                          ],
                          onChanged: (value) {
                            if (value == null) return;
                            setState(() => _language = value);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SettingsSectionCard(
                  title: 'AdMob',
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.info_outline),
                    title: Text('App ID'),
                    subtitle: Text(AdMobConfig.appId),
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(12, 0, 12, 12),
            child: AdBanner(adUnitId: AdMobConfig.sectionBannerUnit),
          ),
        ],
      ),
    );
  }
}
