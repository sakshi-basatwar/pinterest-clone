import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Your account",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Section
          Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.lightGreenAccent,
                child: Text(
                  "S",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Sakshi",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "View profile",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Settings Section
          _buildSectionTitle("Settings"),
          _buildListTile("Account management"),
          _buildListTile("Profile visibility"),
          _buildListTile("Home feed tuner"),

          // Highlighted Info Box
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: const [
                Icon(Icons.info_outline, color: Colors.black54),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "You can now link your Instagram and other external accounts to Pinterest.",
                    style: TextStyle(color: Colors.black87),
                  ),
                ),
              ],
            ),
          ),

          _buildListTile("Claimed external accounts"),
          _buildListTile("Social permissions"),
          _buildListTile("Notifications"),
          _buildListTile("Privacy and data"),
          _buildListTile("Reports and violations center"),

          const SizedBox(height: 20),

          // Login Section
          _buildSectionTitle("Login"),
          _buildListTile("Security"),
          _buildListTile("Log out"),

          const SizedBox(height: 20),

          // Support Section
          _buildSectionTitle("Support"),
        ],
      ),
    );
  }

  // Helper Widget: Section Title
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
          color: Colors.black87,
        ),
      ),
    );
  }

  // Helper Widget: List Tile
  Widget _buildListTile(String text) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(text, style: const TextStyle(fontSize: 16)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}