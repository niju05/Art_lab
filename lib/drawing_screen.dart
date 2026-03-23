import 'package:flutter/material.dart';

class DrawingScreen extends StatefulWidget {
  const DrawingScreen({super.key});

  @override
  State<DrawingScreen> createState() => _DrawingScreenState();
}

class _DrawingScreenState extends State<DrawingScreen> {
  String orderNo = '';
  String orderName = '';
  String size = 'A4';
  String faceType = 'Single';
  String frame = 'No';

  double price = 0;
  DateTime? dueDate;

  String formatDate(DateTime d) => "${d.day}/${d.month}/${d.year}";

  Widget buildTextField(String hint, Function(String) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white54),
          filled: true,
          fillColor: const Color(0xFF151A2E),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
        onChanged: onChanged,
      ),
    );
  }

  Widget buildDropdown(
    String value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF151A2E),
        borderRadius: BorderRadius.circular(15),
      ),
      child: DropdownButton<String>(
        dropdownColor: const Color(0xFF151A2E),
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e, style: const TextStyle(color: Colors.white)),
              ),
            )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E1A),
      appBar: AppBar(
        title: const Text("Drawing Order 🎨"),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // 🔢 Order No
              buildTextField("Order Number", (v) => orderNo = v),

              // 🏷 Order Name
              buildTextField("Order Name (Client Name)", (v) => orderName = v),

              // 📏 Size
              buildDropdown(size, [
                "A1",
                "A2",
                "A3",
                "A4",
                "A5",
              ], (v) => setState(() => size = v!)),

              // 👤 Face Type
              buildDropdown(faceType, [
                "Single",
                "Double",
              ], (v) => setState(() => faceType = v!)),

              // 🖼 Frame
              buildDropdown(frame, [
                "Yes",
                "No",
              ], (v) => setState(() => frame = v!)),

              // 💰 Price
              buildTextField("Price ₹", (v) {
                price = double.tryParse(v) ?? 0;
              }),

              const SizedBox(height: 10),

              // 📅 Due Date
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
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF151A2E),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        dueDate == null
                            ? "Select Due Date"
                            : formatDate(dueDate!),
                        style: const TextStyle(color: Colors.white),
                      ),
                      const Icon(
                        Icons.calendar_today,
                        color: Color(0xFF00E5FF),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 💾 SAVE BUTTON
              GestureDetector(
                onTap: () {
                  // 👉 You can save this later into your model
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Drawing Order Saved 🎉")),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00E5FF), Color(0xFF2979FF)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    child: Text(
                      "Save Drawing Order",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
