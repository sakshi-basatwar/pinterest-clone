import 'package:flutter/material.dart';

class InviteFriendsPage extends StatelessWidget {
  const InviteFriendsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Close button
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(Icons.close, size: 28),
                onPressed: () => Navigator.pop(context),
              ),
            ),

            const SizedBox(height: 10),

            // Illustration placeholder
            const Icon(Icons.post_add_outlined, size: 80, color: Colors.black),

            const SizedBox(height: 16),

            // Title
            const Text(
              "Find inspiration together",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // Steps
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "1. Share your link\n"
                    "   Your friends need to follow you using your link to message you",
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "2. Your friends follow you\n"
                    "   Each link works for a few friends at a time but you can get as many as you need",
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "3. Follow back!\n"
                    "   Once you’re following each other, you can share ideas, goals and more via direct messages",
                    style: TextStyle(fontSize: 16, height: 1.5),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Share buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  //_shareOption(Icons.whatsapp, "WhatsApp", Colors.green),
                  _shareOption(Icons.message, "Messages", Colors.blue),
                  _shareOption(Icons.email, "Gmail", Colors.red),
                  //_shareOption(FontAwesomeIcons.telegram, "Telegram", Colors.blue),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _shareOption(Icons.link, "Copy link", Colors.black54),
                  _shareOption(Icons.more_horiz, "More", Colors.black54),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // Reusable widget for share option
  static Widget _shareOption(IconData icon, String label, Color color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.grey.shade200,
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}