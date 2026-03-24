import 'package:flutter/material.dart';

class RoomsDetailItem extends StatelessWidget {
  final String content;
  final IconData icon;
  const RoomsDetailItem({super.key, required this.content, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 4),
          Text(content),
        ],
      ),
    );
  }
}
