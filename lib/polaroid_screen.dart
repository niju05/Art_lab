import 'package:flutter/material.dart';

class PolaroidScreen extends StatefulWidget {
  const PolaroidScreen({super.key});

  @override
  State<PolaroidScreen> createState() => _PolaroidScreenState();
}

class _PolaroidScreenState extends State<PolaroidScreen> {
  String orderNo = '';
  String orderName = '';
  int quantity = 0;

  double price = 0;
  DateTime? dueDate;

  String formatDate(DateTime d) => "${d.day}/${d.month}/${d.year}";

  Widget buildTextField(
    String hint,
    Function(String) onChanged, {
    TextInputType type = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        keyboardType: type,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0E1A),
      appBar: AppBar(
        title: const Text("Polaroid Order 📸"),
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

              // 🔢 Quantity
              buildTextField("Number of Polaroids", (v) {
                quantity = int.tryParse(v) ?? 0;
              }, type: TextInputType.number),

              // 💰 Price
              buildTextField("Total Price ₹", (v) {
                price = double.tryParse(v) ?? 0;
              }, type: TextInputType.number),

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
                  // 👉 Later connect to storage
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Polaroid Order Saved 🎉")),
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
                      "Save Polaroid Order",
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
