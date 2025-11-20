import 'package:flutter/material.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/app_drawer.dart';

class SettingsScreen extends StatefulWidget {
  final Function(int)? onNavigate;

  const SettingsScreen({super.key, this.onNavigate});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _soundEnabled = true;
  bool _autoSaveEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEEFF5),
      appBar: const CustomAppBar(),
      drawer: AppDrawer(onNavigate: widget.onNavigate),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Settings Title
            const Text(
              'Settings',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Manage your app preferences',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 30),

            // Notifications Section
            _buildSectionTitle('Notifications'),
            _buildSettingCard(
              icon: Icons.notifications,
              title: 'Push Notifications',
              subtitle: 'Receive task reminders and updates',
              trailing: Switch(
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                },
                activeThumbColor: Colors.blue,
              ),
            ),
            const SizedBox(height: 10),
            _buildSettingCard(
              icon: Icons.volume_up,
              title: 'Sound',
              subtitle: 'Enable notification sounds',
              trailing: Switch(
                value: _soundEnabled,
                onChanged: (value) {
                  setState(() {
                    _soundEnabled = value;
                  });
                },
                activeThumbColor: Colors.blue,
              ),
            ),
            const SizedBox(height: 25),

            // Appearance Section
            _buildSectionTitle('Appearance'),
            _buildSettingCard(
              icon: Icons.dark_mode,
              title: 'Dark Mode',
              subtitle: 'Switch to dark theme',
              trailing: Switch(
                value: _darkModeEnabled,
                onChanged: (value) {
                  setState(() {
                    _darkModeEnabled = value;
                  });
                },
                activeThumbColor: Colors.blue,
              ),
            ),
            const SizedBox(height: 25),

            // Data & Storage Section
            _buildSectionTitle('Data & Storage'),
            _buildSettingCard(
              icon: Icons.save,
              title: 'Auto Save',
              subtitle: 'Automatically save changes',
              trailing: Switch(
                value: _autoSaveEnabled,
                onChanged: (value) {
                  setState(() {
                    _autoSaveEnabled = value;
                  });
                },
                activeThumbColor: Colors.blue,
              ),
            ),
            const SizedBox(height: 10),
            _buildSettingCard(
              icon: Icons.delete_sweep,
              title: 'Clear Completed Tasks',
              subtitle: 'Remove all completed tasks',
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {
                _showClearDialog(context);
              },
            ),
            const SizedBox(height: 25),

            // Account Section
            _buildSectionTitle('Account'),
            _buildSettingCard(
              icon: Icons.person,
              title: 'Profile',
              subtitle: 'Manage your profile information',
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {
                // Navigate to profile
              },
            ),
            const SizedBox(height: 10),
            _buildSettingCard(
              icon: Icons.lock,
              title: 'Privacy',
              subtitle: 'Privacy and security settings',
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {
                // Navigate to privacy settings
              },
            ),
            const SizedBox(height: 25),

            // About Section
            _buildSectionTitle('More'),
            _buildSettingCard(
              icon: Icons.help,
              title: 'Help & Support',
              subtitle: 'Get help and contact support',
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {
                // Navigate to help
              },
            ),
            const SizedBox(height: 10),
            _buildSettingCard(
              icon: Icons.star,
              title: 'Rate App',
              subtitle: 'Rate us on the app store',
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {
                // Open rating
              },
            ),
            const SizedBox(height: 10),
            _buildSettingCard(
              icon: Icons.logout,
              title: 'Logout',
              subtitle: 'Sign out of your account',
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: () {
                _showLogoutDialog(context);
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 5),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildSettingCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.blue, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
        ),
        trailing: trailing,
      ),
    );
  }

  void _showClearDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Completed Tasks'),
        content: const Text(
          'Are you sure you want to delete all completed tasks? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Completed tasks cleared'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Logged out successfully'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
