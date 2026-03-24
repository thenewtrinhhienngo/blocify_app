import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(20),
      children: [
        CircleAvatar(
          radius: 60,
          backgroundImage:
              AssetImage('assets/avatar.png'), // Thêm ảnh avatar phù hợp
        ),
        SizedBox(height: 20),
        Center(
            child: Text('Nguyễn Văn A',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
        Center(
            child: Text('nguyen.vana@example.com',
                style: TextStyle(color: Colors.grey[700]))),
        SizedBox(height: 30),
        _buildListTile(Icons.edit, 'Chỉnh sửa thông tin', () {}),
        _buildListTile(Icons.lock, 'Đổi mật khẩu', () {}),
        _buildListTile(Icons.payment, 'Quản lý thanh toán', () {}),
        _buildListTile(Icons.build, 'Lịch sử bảo trì', () {}),
        SizedBox(height: 40),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            padding: EdgeInsets.symmetric(vertical: 15),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: () {
            Navigator.popUntil(context, ModalRoute.withName('/'));
          },
          child: Text('Đăng xuất', style: TextStyle(fontSize: 16)),
        ),
      ],
    );
  }

  Widget _buildListTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      trailing: Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
