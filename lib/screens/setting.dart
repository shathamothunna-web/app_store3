import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        title: const Text("Settings", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          _buildSectionHeader("Account Settings"),
          _buildSettingTile(Icons.lock_outline, "Change Password", () {
            // انتقل لصفحة تغيير كلمة المرور
          }),
          _buildSettingTile(Icons.language, "Language", () {
            // اختيار اللغة
          }),
          const SizedBox(height: 20),
          _buildSectionHeader("Notifications"),
          _buildSwitchTile("Push Notifications", _notificationsEnabled, (val) {
            setState(() => _notificationsEnabled = val);
          }),
          const SizedBox(height: 20),
          _buildSectionHeader("Appearance"),
          _buildSwitchTile("Dark Mode", _darkMode, (val) {
            setState(() => _darkMode = val);
          }),
          const SizedBox(height: 20),
          _buildSettingTile(Icons.info_outline, "About App", () {}),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF1976D2),
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildSettingTile(IconData icon, String title, VoidCallback onTap) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF1976D2)),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  Widget _buildSwitchTile(String title, bool value, Function(bool) onChanged) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: SwitchListTile(
        title: Text(title),
        activeColor: const Color(0xFF1976D2),
        value: value,
        onChanged: onChanged,
      ),
    );
  }
}
