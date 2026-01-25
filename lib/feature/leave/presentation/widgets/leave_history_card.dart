import 'package:flutter/material.dart';
import 'package:hrms/feature/leave/presentation/widgets/leave_table.dart';

class LeaveHistoryCard extends StatelessWidget {
  const LeaveHistoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Leave History',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          LeaveTable(),
        ],
      ),
    );
  }
}
