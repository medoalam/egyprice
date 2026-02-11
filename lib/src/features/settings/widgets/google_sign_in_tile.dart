import 'package:flutter/material.dart';

class GoogleSignInTile extends StatelessWidget {
  const GoogleSignInTile({
    required this.onTap,
    super.key,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const CircleAvatar(child: Icon(Icons.g_mobiledata)),
      title: const Text('Google Sign-In'),
      subtitle: const Text('Connect your account to sync preferences and alerts.'),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
