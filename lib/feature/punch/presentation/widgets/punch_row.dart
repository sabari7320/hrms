import 'package:flutter/material.dart';
import 'package:hrms/core/utils/date_formatter.dart';

import '../../domain/entity/punch_entity.dart';

class PunchRow extends StatelessWidget {
  final PunchEntity entity;

  const PunchRow({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              //entity.punchAt,
              AppDateFormatter.ddMMyyyy(DateTime.parse(entity.punchAt)),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              // entity.punchAt,
              AppDateFormatter.timeWithAmPm(DateTime.parse(entity.punchAt)),
            ),
          ),
          Expanded(flex: 1, child: Text(entity.deviceId.toString())),
        ],
      ),
    );
  }
}
