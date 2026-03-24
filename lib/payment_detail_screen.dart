import 'package:flutter/material.dart';

class PaymentDetailScreen extends StatelessWidget {
  const PaymentDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          "Chi tiết thanh toán",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.receipt_long, color: Colors.blue),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ===== CARD CHÍNH =====
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E5AA8), Color(0xFF3A7BD5)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("TỔNG THANH TOÁN",
                    style: TextStyle(color: Colors.white70)),
                SizedBox(height: 10),
                Text("\$2450.00",
                    style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                SizedBox(height: 10),
                Chip(
                  label: Text("Chưa thanh toán"),
                  backgroundColor: Colors.white24,
                  labelStyle: TextStyle(color: Colors.white),
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ===== CHI TIẾT =====
          sectionTitle("Chi tiết hóa đơn"),

          detailRow("Loại phí", "Phí dịch vụ hàng tháng"),
          detailRow("Chu kỳ", "Tháng 10/2023"),
          detailRow("Hạn thanh toán", "31/10/2023"),
          detailRow("Phương thức", "Chưa chọn"),

          const SizedBox(height: 20),

          // ===== BREAKDOWN =====
          sectionTitle("Chi tiết chi phí"),

          priceRow("Tiền thuê", "\$1450.00"),
          priceRow("Phí dịch vụ", "\$1000.00"),
          priceRow("Thuế", "\$10.00"),

          const Divider(height: 30),

          priceRow("Tổng cộng", "\$2.450.00", isTotal: true),

          const SizedBox(height: 20),

          // ===== CẢNH BÁO =====
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.orange[100],
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.warning, color: Colors.orange),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                      "Hóa đơn này cần được thanh toán trong vòng 5 ngày để tránh phí trễ hạn."),
                )
              ],
            ),
          ),

          const SizedBox(height: 30),

          // ===== BUTTON =====
          SizedBox(
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E5AA8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Thanh toán thành công (demo)")),
                );
              },
              child: const Text(
                "Thanh toán ngay",
                style: TextStyle(fontSize: 16),
              ),
            ),
          )
        ],
      ),
    );
  }

  // ===== TITLE =====
  static Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  // ===== DETAIL ROW =====
  static Widget detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  // ===== PRICE ROW =====
  static Widget priceRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontWeight: isTotal ? FontWeight.bold : FontWeight.normal)),
          Text(value,
              style: TextStyle(
                  fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                  color: isTotal ? Colors.blue : Colors.black)),
        ],
      ),
    );
  }
}
