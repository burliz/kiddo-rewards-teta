import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kiddo_rewards/src/common_widgets/bottom_nav_bar.dart';
import 'package:lucide_icons/lucide_icons.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Text(
                    'Settings',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0A1B69),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildSectionHeader('Account'),
                  _buildSettingItem(LucideIcons.user, 'Parent Profile', () {}),
                  _buildSettingItem(LucideIcons.users, 'Manage Children', () {}),
                  const SizedBox(height: 24),
                  _buildSectionHeader('App Settings'),
                  _buildSettingItem(LucideIcons.moon, 'Dark Mode', () {}, hasSwitch: true),
                  _buildSettingItem(LucideIcons.bell, 'Notifications', () {}, hasSwitch: true),
                  const SizedBox(height: 24),
                  _buildSectionHeader('Support'),
                  _buildSettingItem(LucideIcons.shield, 'Privacy Policy', () {}),
                  _buildSettingItem(LucideIcons.mail, 'Contact Support', () {}),
                  _buildSettingItem(LucideIcons.logOut, 'Log Out', () {}, isDestructive: true),
                ],
              ),
            ),
            const CustomBottomNavBar(currentIndex: 3),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey[500],
        ),
      ),
    );
  }

  Widget _buildSettingItem(IconData icon, String title, VoidCallback onTap,
      {bool hasSwitch = false, bool isDestructive = false}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: hasSwitch ? null : onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDestructive ? Colors.red[50] : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: isDestructive ? Colors.red : const Color(0xFF64748B),
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isDestructive ? Colors.red : Colors.black,
          ),
        ),
        trailing: hasSwitch
            ? Switch(value: false, onChanged: (v) {}, activeColor: const Color(0xFF3F76E5))
            : const Icon(LucideIcons.chevronRight, size: 16, color: Colors.grey),
      ),
    );
  }
}
