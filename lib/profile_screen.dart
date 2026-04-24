import 'package:flutter/material.dart';
import 'package:mad_lab_7/app_drawer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      drawer: const AppDrawer(selectedIndex: 1),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        children: [
          Center(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 80,
                  backgroundImage: AssetImage('assets/images/myImage.jpeg'),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Ahsan Amin",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  "ahsanlma5e@gmail.com",
                  style: TextStyle(fontSize: 14, color: Colors.blue),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Divider(),
          _buildInfoTile(
            icon: Icons.email,
            title: "Email",
            subtitle: "ahsanlma5e@gmail.com",
          ),
          const Divider(),
          _buildInfoTile(
            icon: Icons.phone,
            title: "Phone",
            subtitle: "+92 123 456789",
          ),
          const Divider(),
          _buildInfoTile(
            icon: Icons.badge_outlined,
            title: "Student ID",
            subtitle: "03-134231-035",
          ),
          const Divider(),
          _buildInfoTile(
            icon: Icons.apartment,
            title: "Department",
            subtitle: "Computer Science",
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        children: [
          Icon(icon, size: 22, color: Colors.grey[600]),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
