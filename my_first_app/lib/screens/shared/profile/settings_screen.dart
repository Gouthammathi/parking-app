import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _locationServices = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: ListView(
        children: [
          _buildSection(
            context,
            title: 'Notifications',
            children: [
              SwitchListTile(
                title: Text('Enable Notifications'),
                subtitle: Text('Receive app notifications'),
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                },
              ),
              SwitchListTile(
                title: Text('Push Notifications'),
                subtitle: Text('Get push notifications'),
                value: _pushNotifications,
                onChanged: _notificationsEnabled
                    ? (value) {
                        setState(() {
                          _pushNotifications = value;
                        });
                      }
                    : null,
              ),
              SwitchListTile(
                title: Text('Email Notifications'),
                subtitle: Text('Receive updates via email'),
                value: _emailNotifications,
                onChanged: _notificationsEnabled
                    ? (value) {
                        setState(() {
                          _emailNotifications = value;
                        });
                      }
                    : null,
              ),
            ],
          ),
          
          _buildSection(
            context,
            title: 'Privacy & Security',
            children: [
              SwitchListTile(
                title: Text('Location Services'),
                subtitle: Text('Allow app to access your location'),
                value: _locationServices,
                onChanged: (value) {
                  setState(() {
                    _locationServices = value;
                  });
                },
              ),
              ListTile(
                leading: Icon(Icons.lock_outline),
                title: Text('Change Password'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Navigate to change password
                },
              ),
              ListTile(
                leading: Icon(Icons.fingerprint),
                title: Text('Biometric Authentication'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Navigate to biometric settings
                },
              ),
            ],
          ),
          
          _buildSection(
            context,
            title: 'Appearance',
            children: [
              SwitchListTile(
                title: Text('Dark Mode'),
                subtitle: Text('Use dark theme'),
                value: _darkMode,
                onChanged: (value) {
                  setState(() {
                    _darkMode = value;
                  });
                },
              ),
              ListTile(
                leading: Icon(Icons.language),
                title: Text('Language'),
                subtitle: Text('English'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Show language selection
                },
              ),
            ],
          ),
          
          _buildSection(
            context,
            title: 'Data & Storage',
            children: [
              ListTile(
                leading: Icon(Icons.download_outlined),
                title: Text('Download Data'),
                subtitle: Text('Download your personal data'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Download data
                },
              ),
              ListTile(
                leading: Icon(Icons.delete_outline),
                title: Text('Clear Cache'),
                subtitle: Text('Free up storage space'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  _showClearCacheDialog();
                },
              ),
            ],
          ),
          
          _buildSection(
            context,
            title: 'Account',
            children: [
              ListTile(
                leading: Icon(Icons.delete_forever, color: AppColors.error),
                title: Text(
                  'Delete Account',
                  style: TextStyle(color: AppColors.error),
                ),
                subtitle: Text('Permanently delete your account'),
                trailing: Icon(Icons.chevron_right, color: AppColors.error),
                onTap: () {
                  _showDeleteAccountDialog();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ...children,
        Divider(height: 1),
      ],
    );
  }

  void _showClearCacheDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Clear Cache'),
        content: Text('Are you sure you want to clear the app cache?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Cache cleared successfully')),
              );
            },
            child: Text('Clear'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(Icons.warning, color: AppColors.error, size: 48),
        title: Text('Delete Account'),
        content: Text(
          'This action cannot be undone. All your data will be permanently deleted.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Implement account deletion
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }
}

