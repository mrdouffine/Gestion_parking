import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../auth/login_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkMode = false;
  bool _locationEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView(
        children: [
          _buildSectionHeader('Général'),
          SwitchListTile(
            title: const Text('Notifications'),
            subtitle: const Text('Recevoir des alertes de fin de stationnement'),
            value: _notificationsEnabled,
            activeColor: AppTheme.primaryColor,
            onChanged: (val) => setState(() => _notificationsEnabled = val),
          ),
           SwitchListTile(
            title: const Text('Mode Sombre'),
            value: _darkMode,
            activeColor: AppTheme.primaryColor,
            onChanged: (val) => setState(() => _darkMode = val),
          ),
          _buildSectionHeader('Confidentialité'),
           SwitchListTile(
            title: const Text('Localisation'),
            subtitle: const Text('Utiliser votre position pour trouver des parkings'),
            value: _locationEnabled,
            activeColor: AppTheme.primaryColor,
            onChanged: (val) => setState(() => _locationEnabled = val),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('À propos'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
               showAboutDialog(
                context: context,
                applicationName: 'Gestion Parking',
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2024 Parking Solutions',
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Déconnexion', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Colors.grey[600],
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
