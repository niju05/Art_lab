import 'package:flutter/material.dart';

class HamperScreen extends StatefulWidget {
  @override
  State<HamperScreen> createState() => _HamperScreenState();
}

class _HamperScreenState extends State<HamperScreen> {
  String size = '';
  String items = '';
  double price = 0;
  DateTime? dueDate;

  String formatDate(DateTime d) => "${d.day}/${d.month}/${d.year}";

  // 🔥 CARD WIDGET
  Widget buildCard(Widget child) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      body: Stack(
        children: [
          // 🔥 BACKGROUND IMAGE
          SizedBox.expand(
            child: Image.asset('assets/download.jpg', fit: BoxFit.cover),
          ),

          // 🔥 DARK OVERLAY
          Container(color: Colors.black.withOpacity(0.5)),

          // 🔥 CONTENT
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const SizedBox(height: 30),
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),

                const SizedBox(height: 10), // spacing from top
                // 🖼️ HAMPER IMAGE
                Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      "assets/Cute Hamper.jpg",
                      height: 150,
                      width: 150,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 📦 SIZE CARD
                buildCard(
                  TextField(
                    decoration: const InputDecoration(
                      hintText: "Hamper Size",
                      hintStyle: TextStyle(color: Colors.black54),
                      border: InputBorder.none,
                    ),
                    onChanged: (v) => size = v,
                  ),
                ),

                // 📦 ITEMS CARD
                buildCard(
                  TextField(
                    style: const TextStyle(
                      color: Colors.black,
                    ), // 🔥 text color
                    decoration: const InputDecoration(
                      hintText: "Items inside hamper",
                      hintStyle: TextStyle(color: Colors.black54), // hint color
                      border: InputBorder.none,
                    ),
                    onChanged: (v) => size = v,
                  ),
                ),

                // 📦 PRICE CARD
                buildCard(
                  TextField(
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Price",
                      hintStyle: TextStyle(color: Colors.black54),
                      border: InputBorder.none,
                    ),
                    onChanged: (v) => price = double.tryParse(v) ?? 0,
                  ),
                ),

                // 📦 DATE CARD
                buildCard(
                  GestureDetector(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                      );

                      if (picked != null) {
                        setState(() => dueDate = picked);
                      }
                    },
                    child: Text(
                      dueDate == null
                          ? "Select Due Date"
                          : formatDate(dueDate!),
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // 🔘 SUBMIT BUTTON (NO CARD)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {
                      // save logic
                    },
                    child: const Text(
                      "Submit Order",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
