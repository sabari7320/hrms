import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../domain/entity/attendance_entity.dart';

// class AttendanceRow extends StatelessWidget {
//   final AttendanceEntity entity;

//   const AttendanceRow({super.key, required this.entity});

//   @override
//   Widget build(BuildContext context) {
//     final dateFmt = DateFormat('dd-MM-yyyy');
//     final timeFmt = DateFormat('hh:mm a');

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
//       child: Row(
//         children: [
//           _Cell(dateFmt.format(entity.date), flex: 3),
//           _Cell(timeFmt.format(entity.punchIn!), flex: 3),
//           _Cell(timeFmt.format(entity.punchOut!), flex: 3),
//           _Cell(entity.earlyBy ?? entity.lateBy ?? '--', flex: 3),
//           _Cell('5--', flex: 3),
//           _Cell('6--', flex: 3),
//         ],
//       ),
//     );
//   }
// }

// class _Cell extends StatelessWidget {
//   final String text;
//   final int flex;

//   const _Cell(this.text, {required this.flex});

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       flex: flex,
//       child: Text(text, style: const TextStyle(color: Colors.black87)),
//     );
//   }
// }

class AttendanceRow extends StatelessWidget {
  final AttendanceEntity entity;
  const AttendanceRow({super.key, required this.entity});

  static const double colWidth = 120;

  @override
  Widget build(BuildContext context) {
    final dateFmt = DateFormat('dd-MM-yyyy');
    final timeFmt = DateFormat('hh:mm a');

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          _Cell(dateFmt.format(entity.date)),
          _Cell(timeFmt.format(entity.punchIn!)),
          _Cell(timeFmt.format(entity.punchOut!)),
          _Cell(entity.lateBy ?? '--'),
          _Cell(entity.lateBy ?? '--'),
          _Cell(entity.earlyBy ?? '--'),
        ],
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  final String text;
  const _Cell(this.text);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.black87),
      ),
    );
  }
}
