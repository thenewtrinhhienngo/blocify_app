import 'dart:ffi';

import 'package:blocify_app/components/room_card.dart';
import 'package:blocify_app/util/rooms_fake_data.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String? selectedFloor;
  String? selectedPrice;
  String? selectedStatus;
  List<Map<String, dynamic>> filteredRooms = [];

  final List<String> floorOptions = ['Tất cả', 'Tầng 1', 'Tầng 3'];
  final List<String> priceOptions = [
    'Tất cả',
    'Dưới 50M',
    '50M - 60M',
    'Trên 60M',
  ];
  final List<String> statusOptions = ['Tất cả', 'Đang thuê', 'Trống'];

  @override
  void initState() {
    super.initState();
    filteredRooms = List.from(rooms);
  }

  void _filterRooms() {
    setState(() {
      filteredRooms = rooms.where((room) {
        // Filter by floor
        if (selectedFloor != null && selectedFloor != 'Tất cả') {
          int floor = selectedFloor == 'Tầng 1' ? 1 : 3;
          if (room['floors'] != floor) return false;
        }

        // Filter by price
        if (selectedPrice != null && selectedPrice != 'Tất cả') {
          int price = int.parse(room['price'].toString());
          if (selectedPrice == 'Dưới 50M' && price >= 50000000) return false;
          if (selectedPrice == '50M - 60M' &&
              (price < 50000000 || price > 60000000))
            return false;
          if (selectedPrice == 'Trên 60M' && price <= 60000000) return false;
        }

        // Filter by status
        if (selectedStatus != null && selectedStatus != 'Tất cả') {
          if (room['status'] != selectedStatus) return false;
        }

        return true;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Column(
        children: [
          // A List Of Dropdown filter
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dropdown 1 - Floor
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButton<String>(
                  value: selectedFloor,
                  hint: const Text('Tầng'),
                  items: floorOptions.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedFloor = newValue;
                    });
                    _filterRooms();
                  },
                  underline: const SizedBox(),
                ),
              ),

              const SizedBox(width: 12),

              // Dropdown 2 - Price
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButton<String>(
                  value: selectedPrice,
                  hint: const Text('Giá'),
                  items: priceOptions.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedPrice = newValue;
                    });
                    _filterRooms();
                  },
                  underline: const SizedBox(),
                ),
              ),

              const SizedBox(width: 12),

              // Dropdown 3 - Status
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButton<String>(
                  value: selectedStatus,
                  hint: const Text('Trạng thái'),
                  items: statusOptions.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedStatus = newValue;
                    });
                    _filterRooms();
                  },
                  underline: const SizedBox(),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Total Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "DANH SÁCH PHÒNG",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[800],
                    ),
                  ),
                  Text(
                    "${filteredRooms.length} Phòng tổng cộng",
                    style: TextStyle(
                      fontSize: 25,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              IconButton(
                onPressed: () {},
                icon: Icon(Icons.menu_outlined, size: 30, color: Colors.black),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // A list of cards showing rooms
          ...filteredRooms.map((room) => RoomCard(room: room)),
        ],
      ),
    );
  }
}
