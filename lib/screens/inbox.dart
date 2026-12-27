import 'package:flutter/material.dart';
import 'package:pinterest/screens/invite.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> updates = [
      {
        'image': 'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
        'title': 'You have a good eye',
        'time': '10h',
      },
      {
        'image': 'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
        'title': 'Vintage paper printable for you',
        'time': '1d',
      },
      {
        'image': 'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
        'title': 'Your taste is excellent',
        'time': '2d',
      },
      {
        'image': 'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
        'title': 'Aesthetic Journal Ideas for you',
        'time': '3d',
      },
      {
        'image': 'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
        'title': 'Scrapbook stickers printable for you',
        'time': '4d',
      },
      {
        'image': 'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
        'title': 'Samarth Name Signature for you',
        'time': '5d',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inbox', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.edit, color: Colors.black),
          )
        ],
      ),
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          ListTile(
            leading: const Icon(Icons.person_add_alt_1_outlined, color: Colors.black),
            title: const Text("Invite your friends"),
            subtitle: const Text("Connect to start chatting"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InviteFriendsPage()),
              );
            },
          ),
          const Padding(
            padding: EdgeInsets.only(top: 12, bottom: 8),
            child: Text("Updates", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          ...updates.map((item) {
            return ListTile(
              leading: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      item['image']!,
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Positioned(
                    left: -2,
                    top: -2,
                    child: Icon(Icons.brightness_1, color: Colors.red, size: 10),
                  )
                ],
              ),
              title: Text(
                item['title']!,
                style: TextStyle(
                  fontWeight: item['title']!.contains("printable") ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              trailing: Text(item['time']!, style: const TextStyle(color: Colors.grey)),
              contentPadding: const EdgeInsets.symmetric(vertical: 4),
            );
          }).toList()
        ],
      ),
    );
  }
}

