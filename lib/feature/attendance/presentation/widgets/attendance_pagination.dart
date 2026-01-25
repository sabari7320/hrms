import 'package:flutter/material.dart';

class AttendancePagination extends StatelessWidget {
  const AttendancePagination({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          _PageButton(label: 'Prev'),
          Text('Page 1 of 10'),
          _PageButton(label: 'Next'),
        ],
      ),
    );
  }
}

class _PageButton extends StatelessWidget {
  final String label;

  const _PageButton({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.circle_outlined, size: 14),
        const SizedBox(width: 6),
        Text(label),
      ],
    );
  }
}
