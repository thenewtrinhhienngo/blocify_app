import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),

      // AppBar
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          "Thông báo",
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
          const Text("TÓM TẮT HỘP THƯ", style: TextStyle(color: Colors.grey)),

          const SizedBox(height: 8),

          const Text(
            "Cập nhật tin tức với Blocify",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // Button chính
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E5AA8),
              borderRadius: BorderRadius.circular(30),
            ),
            alignment: Alignment.center,
            child: const Text(
              "✓ Đánh dấu tất cả là đã đọc",
              style: TextStyle(color: Colors.white),
            ),
          ),

          const SizedBox(height: 12),

          // Button phụ
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(30),
            ),
            alignment: Alignment.center,
            child: const Text("⏱ Xem thông báo cũ"),
          ),

          const SizedBox(height: 20),

          // List notifications
          notificationCard(
            color: Colors.red[50]!,
            icon: Icons.build,
            title: "Lịch bảo trì",
            time: "2 giờ trước",
            content:
                "Khẩn cấp: Bảo trì đường ống nước chính được lên lịch vào ngày mai từ 10 giờ sáng đến 2 giờ chiều.",
            tag: "KHẨN CẤP",
            tagColor: Colors.red,
          ),

          notificationCard(
            color: Colors.blue[50]!,
            icon: Icons.bar_chart,
            title: "Khảo sát cộng đồng mới",
            time: "5 giờ trước",
            content:
                "Chúng tôi đang bình chọn bảng màu mới cho sảnh sân thượng.",
            tag: "MỚI",
            tagColor: Colors.blue,
          ),

          notificationCard(
            color: Colors.grey[200]!,
            icon: Icons.payment,
            title: "Đã nhận thanh toán tiền thuê",
            time: "Hôm qua",
            content: "Khoản thanh toán cho tháng 10 đã được xử lý thành công.",
            tag: "ĐÃ ĐỌC",
            tagColor: Colors.grey,
          ),

          notificationCard(
            color: Colors.blue[50]!,
            icon: Icons.vpn_key,
            title: "Đã giao bưu kiện",
            time: "Oct 24",
            content: "Một bưu kiện đã được đặt trong tủ đồ an toàn #402.",
            tag: "MỚI",
            tagColor: Colors.blue,
          ),
        ],
      ),

      // Bottom nav giống UI
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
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

  static Widget notificationCard({
    required Color color,
    required IconData icon,
    required String title,
    required String time,
    required String content,
    required String tag,
    required Color tagColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: tagColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(time, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(content),
                const SizedBox(height: 10),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: tagColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(tag,
                      style: TextStyle(color: tagColor, fontSize: 12)),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
