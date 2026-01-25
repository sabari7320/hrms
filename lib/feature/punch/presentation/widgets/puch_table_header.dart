import 'package:flutter/material.dart';

class PunchTableHeader extends StatelessWidget {
  const PunchTableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      color: Colors.grey.shade200,
      child: const Row(
        children: [
          _HeaderCell('Date', 2),
          _HeaderCell('Punch Time', 2),
          _HeaderCell('Device ID', 1),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String text;
  final int flex;

  const _HeaderCell(this.text, this.flex);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
