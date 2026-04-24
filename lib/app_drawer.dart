import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'setting_screen.dart';
import 'about_screen.dart';

class AppDrawer extends StatelessWidget {
  final int selectedIndex;

  const AppDrawer({super.key, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(color: Colors.blue),
            child: SizedBox(
              height: 250,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage(
                        'assets/images/myImage.jpeg',
                      ),
                      backgroundColor: Colors.white,
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Ahsan Amin",
                      style: TextStyle(fontSize: 24, color: Colors.white),
                    ),
                    Text(
                      "ahsanlma5e@gmail.com",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  context,
                  icon: Icons.home,
                  title: "Home",
                  index: 0,
                  destination: const HomeScreen(),
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.person,
                  title: "Profile",
                  index: 1,
                  destination: const ProfileScreen(),
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.settings,
                  title: "Settings",
                  index: 2,
                  destination: const SettingScreen(),
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.info_outline_rounded,
                  title: "About",
                  index: 3,
                  destination: const AboutScreen(),
                ),
                const Divider(color: Colors.grey, thickness: 1),
                ListTile(
                  leading: const Icon(Icons.logout, size: 24, color: Colors.red),
                  title: const Text(
                    "Logout",
                    style: TextStyle(fontSize: 16, color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _showLogoutDialog(context);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required int index,
    required Widget destination,
  }) {
    final bool isSelected = selectedIndex == index;
    return ListTile(
      leading: Icon(
        icon,
        size: 24,
        color: isSelected ? Colors.blue : Colors.grey,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          color: isSelected ? Colors.blue : Colors.grey,
        ),
      ),
      // selected: isSelected,
      selected: isSelected,
      onTap: () {
        Navigator.pop(context); // Close drawer
        if (!isSelected) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => destination),
          );
        }
      },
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
}
