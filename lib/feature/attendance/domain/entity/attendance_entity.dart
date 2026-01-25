import 'package:equatable/equatable.dart';

class AttendanceEntity extends Equatable {
  final DateTime date;
  final DateTime? shiftStart;
  final DateTime? shiftEnd;
  final DateTime? punchIn;
  final DateTime? punchOut;
  final String? lateBy;
  final String? earlyBy;

  const AttendanceEntity({
    required this.date,
    this.shiftStart,
    this.shiftEnd,
    this.punchIn,
    this.punchOut,
    this.lateBy,
    this.earlyBy,
  });

  @override
  List<Object?> get props => [
    date,
    shiftStart,
    shiftEnd,
    punchIn,
    punchOut,
    lateBy,
    earlyBy,
  ];
}
