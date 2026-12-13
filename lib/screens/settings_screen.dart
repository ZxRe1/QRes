import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.themeMode, required this.onThemeChanged});
  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Setelan', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Tema aplikasi', style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              RadioListTile<ThemeMode>(
                contentPadding: EdgeInsets.zero,
                value: ThemeMode.system,
                groupValue: themeMode,
                onChanged: (v) { if (v != null) onThemeChanged(v); },
                title: const Text('Ikuti sistem'),
              ),
              RadioListTile<ThemeMode>(
                contentPadding: EdgeInsets.zero,
                value: ThemeMode.light,
                groupValue: themeMode,
                onChanged: (v) { if (v != null) onThemeChanged(v); },
                title: const Text('Terang'),
              ),
              RadioListTile<ThemeMode>(
                contentPadding: EdgeInsets.zero,
                value: ThemeMode.dark,
                groupValue: themeMode,
                onChanged: (v) { if (v != null) onThemeChanged(v); },
                title: const Text('Gelap'),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        const Card(
          child: ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Tentang QRess'),
            subtitle: Text('QR Generator & Scanner • Versi 1.0.0'),
          ),
        ),
      ],
    );
  }
}
