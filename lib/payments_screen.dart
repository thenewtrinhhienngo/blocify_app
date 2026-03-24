import 'package:flutter/material.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.black),
        title: const Text(
          "Thanh toán",
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications, color: Colors.blue),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ===== SỐ DƯ =====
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
                Text("SỐ DƯ HIỆN TẠI", style: TextStyle(color: Colors.white70)),
                SizedBox(height: 10),
                Text("\$0.00",
                    style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                SizedBox(height: 10),
                Chip(
                  label: Text("HẠN TRONG 5 NGÀY"),
                  backgroundColor: Colors.white24,
                  labelStyle: TextStyle(color: Colors.white),
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Text("Hóa đơn hiện tại",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

          const SizedBox(height: 10),

          // ===== HÓA ĐƠN =====
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Phí dịch vụ hàng tháng",
                        style: TextStyle(fontSize: 16)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text("Chưa thanh toán",
                          style: TextStyle(color: Colors.red)),
                    )
                  ],
                ),
                const SizedBox(height: 5),
                const Text("Hạn: 31/10/2023"),
                const Divider(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("\$2.450.00",
                        style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue)),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        foregroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/payment-detail');
                      },
                      child: const Text("Thanh toán ngay"),
                    )
                  ],
                )
              ],
            ),
          ),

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
                      "Bạn có 1 hóa đơn tiện ích chưa thanh toán từ chu kỳ trước."),
                )
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Lịch sử thanh toán",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              Text("BỘ LỌC", style: TextStyle(color: Colors.blue))
            ],
          ),

          const SizedBox(height: 10),

          paymentHistoryItem("Phí dịch vụ - Tháng 9", "30/09/2023", true),
          paymentHistoryItem("Phí dịch vụ - Tháng 8", "31/08/2023", true),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Trang chủ"),
          BottomNavigationBarItem(
              icon: Icon(Icons.campaign), label: "Thông báo"),
          BottomNavigationBarItem(icon: Icon(Icons.warning), label: "Sự cố"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Hồ sơ"),
        ],
      ),
    );
  }

  static Widget paymentHistoryItem(String title, String date, bool paid) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.receipt, color: Colors.blue),
              const SizedBox(width: 10),
              Expanded(child: Text(title)),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text("ĐÃ THANH TOÁN",
                    style: TextStyle(color: Colors.blue, fontSize: 12)),
              )
            ],
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("\$150.00"),
              Text("Xem biên lai >", style: TextStyle(color: Colors.blue))
            ],
          )
        ],
      ),
    );
  }
}
