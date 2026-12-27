import 'package:flutter/material.dart';
import 'package:pinterest/screens/board.dart';
import 'package:pinterest/screens/college.dart';
import 'package:pinterest/screens/create_option.dart';
import 'package:pinterest/screens/pin.dart';

class CreateScreen extends StatelessWidget {
  const CreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with close icon and title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  
                  const Text(
                    "Start creating now",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 28), // To balance the row
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Buttons (Pin, Collage, Board)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CreateOption(
                  icon: Icons.push_pin_outlined,
                  label: "Pin",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PinPage(),
                      ),
                    );
                  },
                ),
                CreateOption(
                  icon: Icons.cut,
                  label: "Collage",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CollagePage(),
                      ),
                    );
                  },
                ),
                CreateOption(
                  icon: Icons.grid_view,
                  label: "Board",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BoardPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// Dummy pages for navigation




