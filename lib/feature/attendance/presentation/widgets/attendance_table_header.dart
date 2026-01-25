import 'package:flutter/material.dart';

// class TableHeader extends StatelessWidget {
//   const TableHeader({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//       color: Colors.grey.shade200,
//       child: Row(
//         children: const [
//           HeaderCell('Date', flex: 3),
//           HeaderCell('Punch In', flex: 3),
//           HeaderCell('Punch Out', flex: 3),
//           HeaderCell('Duration', flex: 3),
//           HeaderCell('Late by', flex: 3),
//           HeaderCell('Early by', flex: 3),
//         ],
//       ),
//     );
//   }
// }

// class HeaderCell extends StatelessWidget {
//   final String text;
//   final int flex;

//   const HeaderCell(this.text, {super.key, required this.flex});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       flex: flex,
//       child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
//     );
//   }
// }

class TableHeader extends StatelessWidget {
  const TableHeader({super.key});

  static const double colWidth = 120;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: const [
          _HeaderCell('Date'),
          _HeaderCell('Punch In'),
          _HeaderCell('Punch Out'),
          _HeaderCell('Duration'),
          _HeaderCell('Late by'),
          _HeaderCell('Early by'),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}
