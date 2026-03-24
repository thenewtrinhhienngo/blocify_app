import 'package:flutter/material.dart';

class MaintenanceGateScreen extends StatefulWidget {
  const MaintenanceGateScreen({super.key});

  @override
  State<MaintenanceGateScreen> createState() => _MaintenanceGateScreenState();
}

class _MaintenanceGateScreenState extends State<MaintenanceGateScreen> {
  late List<Map<String, String>> _requests;
  bool _showForm = false;
  String _selectedCategory = 'Điện';
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Khởi tạo danh sách mặc định
    _requests = [
      {
        'title': 'Sửa vòi nước phòng khách',
        'date': '20/03/2026',
        'status': 'Đang xử lý',
        'category': 'Nước',
        'description': 'Vòi nước bị rò rỉ',
      },
      {
        'title': 'Thay bóng đèn hành lang',
        'date': '18/03/2026',
        'status': 'Hoàn thành',
        'category': 'Điện',
        'description': 'Bóng đèn hành lang bị cháy',
      },
    ];
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Hoàn thành':
        return Colors.green;
      case 'Đang xử lý':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case 'Hoàn thành':
        return Icons.check_circle;
      case 'Đang xử lý':
        return Icons.autorenew;
      default:
        return Icons.pending_actions;
    }
  }

  void _addRequest() {
    if (_titleController.text.isEmpty || _descriptionController.text.isEmpty)
      return;

    setState(() {
      _requests.insert(0, {
        'title': _titleController.text,
        'date':
            '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
        'status': 'Đang xử lý',
        'category': _selectedCategory,
        'description': _descriptionController.text,
      });
      _titleController.clear();
      _descriptionController.clear();
      _showForm = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cổng Bảo Trì'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1E5AA8), Color(0xFF3A7BD5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // ===== FORM THÊM YÊU CẦU =====
          if (_showForm)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: const [
                          Text(
                            'Trạng thái: ',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Chip(
                            label: Text('Đang xử lý'),
                            backgroundColor: Colors.orangeAccent,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: _selectedCategory,
                        items: ['Điện', 'Nước', 'Điều hòa', 'Khác']
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null)
                            setState(() => _selectedCategory = value);
                        },
                        decoration: const InputDecoration(
                          labelText: 'Chọn danh mục',
                          filled: true,
                          fillColor: Color(0xFFE0E0E0),
                          border: InputBorder.none,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Tiêu đề yêu cầu',
                          filled: true,
                          fillColor: Color(0xFFE0E0E0),
                          border: InputBorder.none,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _descriptionController,
                        decoration: const InputDecoration(
                          labelText: 'Mô tả chi tiết',
                          filled: true,
                          fillColor: Color(0xFFE0E0E0),
                          border: InputBorder.none,
                        ),
                        maxLines: 3,
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: _addRequest,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E5AA8),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          'Gửi yêu cầu',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // ===== DANH SÁCH YÊU CẦU =====
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _requests.length,
              itemBuilder: (context, index) {
                final request = _requests[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                    leading: CircleAvatar(
                      radius: 25,
                      backgroundColor: _statusColor(
                        request['status']!,
                      ).withOpacity(0.2),
                      child: Icon(
                        _statusIcon(request['status']!),
                        color: _statusColor(request['status']!),
                        size: 28,
                      ),
                    ),
                    title: Text(
                      request['title']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      '${request['date']} - ${request['category']}\n${request['description']}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    isThreeLine: true,
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: _statusColor(
                          request['status']!,
                        ).withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        request['status']!,
                        style: TextStyle(
                          color: _statusColor(request['status']!),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // ===== NÚT THÊM YÊU CẦU =====
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => setState(() => _showForm = !_showForm),
        label: const Text('Thêm yêu cầu'),
        icon: const Icon(Icons.add),
        backgroundColor: const Color(0xFF1E5AA8),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
