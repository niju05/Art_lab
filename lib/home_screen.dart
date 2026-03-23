import 'dart:async';
import 'package:flutter/material.dart';
import 'data/order_data.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime currentTime = DateTime.now();
  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        currentTime = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  Color getDueColor(DateTime dueDate) {
    final diff = dueDate.difference(DateTime.now()).inDays;

    if (diff <= 1) return const Color(0xFFFF5C5C);
    if (diff <= 3) return const Color(0xFFFFB74D);
    return const Color(0xFF00E676);
  }

  dynamic getNearestOrder() {
    if (orders.isEmpty) return null;
    orders.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    return orders.first;
  }

  String formatDateTime(DateTime dt) {
    return "${dt.day}/${dt.month}/${dt.year}  "
        "${dt.hour.toString().padLeft(2, '0')}:"
        "${dt.minute.toString().padLeft(2, '0')}:"
        "${dt.second.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final nextOrder = getNearestOrder();

    return Scaffold(
      body: Stack(
        children: [
          // 🔥 BACKGROUND IMAGE
          SizedBox.expand(
            child: Image.asset('assets/download.jpg', fit: BoxFit.cover),
          ),

          // 🔥 DARK OVERLAY (important for readability)
          Container(color: Colors.black.withOpacity(0.5)),

          // 🔥 MAIN CONTENT
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔥 Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        "Art Lab ",
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // ⏰ TIME CARD
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color.fromARGB(255, 122, 120, 120),
                          Color.fromARGB(255, 239, 238, 238),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Current Time",
                          style: TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          formatDateTime(currentTime),
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "Upcoming Order",
                    style: TextStyle(fontSize: 20, color: Colors.white70),
                  ),

                  const SizedBox(height: 12),

                  nextOrder == null
                      ? Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [
                                Color.fromARGB(255, 122, 120, 120),
                                Color.fromARGB(255, 239, 238, 238),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "No Orders",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                "You're all caught up 😌",
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        )
                      : Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                getDueColor(nextOrder.dueDate),
                                getDueColor(nextOrder.dueDate).withOpacity(0.6),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Order #${nextOrder.orderNo}",
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "Due: ${nextOrder.dueDate.day}/${nextOrder.dueDate.month}/${nextOrder.dueDate.year}",
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "₹ ${nextOrder.total.toStringAsFixed(2)}",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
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
