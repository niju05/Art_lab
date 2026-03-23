import 'package:flutter/material.dart';
import 'data/order_data.dart';

class OrderListScreen extends StatelessWidget {
  const OrderListScreen({super.key});

  String formatDate(DateTime d) => "${d.day}/${d.month}/${d.year}";

  Color getTypeColor(String type) {
    switch (type) {
      case "Drawing":
        return Colors.blueAccent;
      case "Hamper":
        return Colors.orangeAccent;
      case "Polaroid":
        return Colors.pinkAccent;
      default:
        return Colors.grey;
    }
  }

  IconData getTypeIcon(String type) {
    switch (type) {
      case "Drawing":
        return Icons.brush;
      case "Hamper":
        return Icons.card_giftcard;
      case "Polaroid":
        return Icons.photo;
      default:
        return Icons.inventory;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: const Color(0xFF0B0E1A),
        child: orders.isEmpty
            ? Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF444444), Color(0xFF222222)],
                    ),
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: const [
                      BoxShadow(color: Colors.black54, blurRadius: 20),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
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
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: orders.length,
                itemBuilder: (context, index) {
                  final order = orders[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF151A2E),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,

                      title: Text(
                        "Order #${order.orderNo}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: [
                            Icon(
                              getTypeIcon(order.type),
                              size: 18,
                              color: getTypeColor(order.type),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              order.type,
                              style: TextStyle(color: getTypeColor(order.type)),
                            ),
                            const SizedBox(width: 15),
                            Text(
                              "₹${order.price}",
                              style: const TextStyle(color: Colors.greenAccent),
                            ),
                          ],
                        ),
                      ),

                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.white54,
                      ),

                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            backgroundColor: const Color(0xFF151A2E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            title: const Text(
                              "Order Details",
                              style: TextStyle(color: Colors.white),
                            ),
                            content: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Order No: ${order.orderNo}",
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    "Name: ${order.orderName}",
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    "Type: ${order.type}",
                                    style: TextStyle(
                                      color: getTypeColor(order.type),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    "Due: ${formatDate(order.dueDate)}",
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                  const SizedBox(height: 15),

                                  if (order.type == "Drawing") ...[
                                    Text(
                                      "Size: ${order.drawingSize ?? '-'}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      "Face: ${order.faceType ?? '-'}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      "Frame: ${order.frame == true ? "Yes" : "No"}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],

                                  if (order.type == "Hamper") ...[
                                    Text(
                                      "Size: ${order.hamperSize ?? '-'}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    const Text(
                                      "Items:",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    ...(order.hamperItems ?? []).map(
                                      (e) => Text(
                                        "• $e",
                                        style: const TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],

                                  if (order.type == "Polaroid") ...[
                                    Text(
                                      "Count: ${order.polaroidCount ?? 0}",
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],

                                  const SizedBox(height: 15),
                                  Text(
                                    "Price: ₹${order.price}",
                                    style: const TextStyle(
                                      color: Colors.greenAccent,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Close"),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
