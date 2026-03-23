import 'package:flutter/material.dart';
import 'hamper_screen.dart';
import 'drawing_screen.dart';
import 'polaroid_screen.dart';

class AddOrderScreen extends StatelessWidget {
  const AddOrderScreen({super.key});

  Widget buildCard(
    BuildContext context,
    String title,
    String imagePath,
    Widget page,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 216, 217, 221).withOpacity(0.85),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          children: [
            // 🔥 IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath,
                width: 55,
                height: 55,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 15),

            // 🔥 TITLE
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                color: Color.fromARGB(255, 8, 8, 8),
                fontWeight: FontWeight.w500,
              ),
            ),

            const Spacer(),

            const Icon(Icons.arrow_forward_ios, color: Colors.white54),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 🔥 BACKGROUND IMAGE
          SizedBox.expand(
            child: Image.asset('assets/download.jpg', fit: BoxFit.cover),
          ),

          // 🔥 DARK OVERLAY
          Container(color: Colors.black.withOpacity(0.5)),

          // 🔥 MAIN CONTENT
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 🎁 HAMPER
                  buildCard(
                    context,
                    "Hamper",
                    "assets/Cute Hamper.jpg",
                    HamperScreen(),
                  ),

                  const SizedBox(height: 20),

                  // 🎨 DRAWING
                  buildCard(
                    context,
                    "Drawing",
                    "assets/drawing.jpg",
                    DrawingScreen(),
                  ),

                  const SizedBox(height: 20),

                  // 📸 POLAROID
                  buildCard(
                    context,
                    "Polaroids",
                    "assets/polaroid.jpg",
                    PolaroidScreen(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
