// import 'package:flutter/material.dart';

// class IssuesScreen extends StatelessWidget {
//   const IssuesScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ListView(
//       padding: EdgeInsets.all(20),
//       children: [
//         // Khoản nợ
//         Card(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           color: Colors.orange[50],
//           elevation: 4,
//           child: ListTile(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(16),
//             ),
//             leading: Icon(Icons.money_off, size: 40, color: Colors.orange),
//             title: Text(
//               'Nợ Tồn Đọng',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             subtitle: Text('Bạn có 1 hóa đơn chưa thanh toán'),
//             trailing: Icon(Icons.arrow_forward_ios),
//             onTap: () {},
//           ),
//         ),
//         SizedBox(height: 20),
//         // Khuyến mãi
//         Card(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           color: Colors.pink[50],
//           elevation: 4,
//           child: ListTile(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(16),
//             ),
//             leading: Icon(Icons.star, size: 40, color: Colors.pink),
//             title: Text(
//               'Ưu đãi cư dân',
//               style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             subtitle: Text('Giảm 5% cho tháng tiếp theo'),
//             onTap: () {},
//           ),
//         ),
//         SizedBox(height: 20),
//         // Lịch sử sử dụng
//         Text(
//           'Lịch sử sử dụng',
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         Divider(),
//         _buildUsageItem('Tiền nước tháng 12/2023', '300.000đ', Icons.water),
//         _buildUsageItem(
//           'Tiền điện tháng 1/2024',
//           '867.312đ',
//           Icons.electric_bolt,
//         ),
//       ],
//     );
//   }

//   Widget _buildUsageItem(String title, String amount, IconData icon) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.blue),
//       title: Text(title),
//       trailing: Text(amount, style: TextStyle(fontWeight: FontWeight.bold)),
//       onTap: () {},
//     );
//   }
// }
