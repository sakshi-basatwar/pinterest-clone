import 'package:flutter/material.dart';
import 'package:pinterest/screens/profile.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                // 👇 Added GestureDetector for account icon
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AccountPage()),
                    );
                  },
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.lightGreen[200],
                    child: const Text("S", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
                const Spacer(),
                const Icon(Icons.share),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Text("Pins"),
                Text("Boards", style: TextStyle(fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
                Text("Collages"),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search your Pins',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[200], foregroundColor: Colors.black),
                  onPressed: () {},
                  icon: const Icon(Icons.swap_vert),
                  label: const Text(""),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[200], foregroundColor: Colors.black),
                  onPressed: () {},
                  child: const Text("Group"),
                ),
                const Spacer(),
                const Icon(Icons.add, size: 30),
              ],
            ),
            const SizedBox(height: 20),

            // First Board
            BoardCard(
              title: "Printable vintage art",
              imageUrls: [
                "https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946",
                "https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946",
              ],
              pins: "5 Pins",
              time: "1w",
            ),
            const SizedBox(height: 20),

            // Second Board
            BoardCard(
              title: "Unorganized ideas",
              imageUrls: [
                "https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946",
                "https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946",
              ],
              isOrganize: true,
            ),
          ],
        ),
      ),
    );
  }
}

class BoardCard extends StatelessWidget {
  final String title;
  final List<String> imageUrls;
  final String? pins;
  final String? time;
  final bool isOrganize;

  const BoardCard({
    super.key,
    required this.title,
    required this.imageUrls,
    this.pins,
    this.time,
    this.isOrganize = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...imageUrls.map(
          (url) => Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(url, width: 90, height: 90, fit: BoxFit.cover),
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              if (pins != null && time != null) Text("$pins  $time", style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
        if (isOrganize)
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey[200],
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {},
            child: const Text("Organize"),
          ),
      ],
    );
  }
}

// 👇 Dummy Account Page
