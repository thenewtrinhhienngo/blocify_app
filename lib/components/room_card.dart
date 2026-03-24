import 'package:blocify_app/components/rooms_detail_item.dart';
import 'package:flutter/material.dart';

class RoomCard extends StatelessWidget {
  final Map<String, dynamic> room;
  const RoomCard({super.key, required this.room});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Room Name, Populatity, Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      room['roomName'],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Icon(Icons.group, size: 16, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text('Số cư dân: ${room['popularity']}'),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 144, 200, 246),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    '${room['status']}',
                    style: TextStyle(
                      color: Colors.blue[800],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            // Area, Price, and other details
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Items of details that has icon and text on that
                RoomsDetailItem(
                  content: "${room['area']} m²",
                  icon: Icons.square_foot,
                ),
                RoomsDetailItem(
                  content: "${room['floors']} tầng",
                  icon: Icons.layers,
                ),
                RoomsDetailItem(
                  content: "${room['price']} VND",
                  icon: Icons.attach_money,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
