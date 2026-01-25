import 'package:flutter/material.dart';
import 'profile_info_row.dart';

class ProfileSection extends StatelessWidget {
  final String title;
  final Map<String, String> items;

  const ProfileSection({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: items.entries
                  .map((e) => ProfileInfoRow(label: e.key, value: e.value))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
