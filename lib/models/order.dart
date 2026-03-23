class Order {
  // 🔹 Common fields
  String orderNo;
  String orderName;
  String type; // Hamper / Drawing / Polaroid
  DateTime dueDate;
  double price;

  // 🔹 Drawing fields
  String? drawingSize; // A1–A5
  String? faceType; // Single / Double
  bool? frame; // true / false

  // 🔹 Hamper fields
  String? hamperSize;
  List<String>? hamperItems;

  // 🔹 Polaroid fields
  int? polaroidCount;

  Order({
    required this.orderNo,
    required this.orderName,
    required this.type,
    required this.dueDate,
    required this.price,

    // Optional (type-based)
    this.drawingSize,
    this.faceType,
    this.frame,

    this.hamperSize,
    this.hamperItems,

    this.polaroidCount,
  });
}
