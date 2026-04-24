import 'package:flutter/material.dart';
import 'package:mad_lab_7/app_drawer.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool _isNotificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      drawer: const AppDrawer(selectedIndex: 2),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        children: [
          // General Section Card
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section Title inside Card
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    "General",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Divider(height: 1, thickness: 1, color: Colors.grey[200]),
                ListTile(
                  leading: Icon(Icons.notifications, size: 24, color: Colors.grey[600]),
                  title: Text("Notifications", style: TextStyle(fontSize: 16)),
                  trailing: Switch(
                    value: _isNotificationsEnabled,
                    onChanged: (bool value) {
                      setState(() {
                        _isNotificationsEnabled = value;
                      });
                    },
                    activeColor: Colors.blue,
                  ),
                ),
                Divider(height: 1, thickness: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: Icon(Icons.privacy_tip, size: 24, color: Colors.grey[600]),
                  title: Text("Privacy", style: TextStyle(fontSize: 16)),
                  trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
                  onTap: () {},
                ),
                Divider(height: 1, thickness: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: Icon(Icons.language, size: 24, color: Colors.grey[600]),
                  title: Text("Language", style: TextStyle(fontSize: 16)),
                  subtitle: Text("English", style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                  trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
                  onTap: () {},
                ),
              ],
            ),
          ),

          SizedBox(height: 16),

          // Preferences Section Card
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    "Preferences",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Divider(height: 1, thickness: 1, color: Colors.grey[200]),
                ListTile(
                  leading: Icon(Icons.brightness_6, size: 24, color: Colors.grey[600]),
                  title: Text("Theme", style: TextStyle(fontSize: 16)),
                  subtitle: Text("Light", style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                  trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
                  onTap: () {},
                ),
                Divider(height: 1, thickness: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: Icon(Icons.text_fields, size: 24, color: Colors.grey[600]),
                  title: Text("Text Size", style: TextStyle(fontSize: 16)),
                  subtitle: Text("Medium", style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                  trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
                  onTap: () {},
                ),
              ],
            ),
          ),

          SizedBox(height: 16),

          // Account Section Card
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    "Account",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                Divider(height: 1, thickness: 1, color: Colors.grey[200]),
                ListTile(
                  leading: Icon(Icons.lock, size: 24, color: Colors.grey[600]),
                  title: Text("Change Password", style: TextStyle(fontSize: 16)),
                  trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
                  onTap: () {},
                ),
                Divider(height: 1, thickness: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: Icon(Icons.logout, size: 24, color: Colors.red[400]),
                  title: Text("Logout", style: TextStyle(fontSize: 16, color: Colors.red[400])),
                  onTap: () {
                    _showLogoutDialog(context);
                  },
                ),
              ],
            ),
          ),

          SizedBox(height: 40),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logged out successfully")),
                );
              },
              child: const Text("Logout", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
  // Widget _buildSectionHeader(String title) {
  //   return Padding(
  //     padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
  //     child: Text(
  //       title,
  //       style: const TextStyle(
  //         fontSize: 16,
  //         fontWeight: FontWeight.bold,
  //         color: Colors.blue,
  //       ),
  //     ),
  //   );
  // }
}
