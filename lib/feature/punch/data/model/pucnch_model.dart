import 'package:hrms/feature/punch/domain/entity/punch_entity.dart';

class PunchModel extends PunchEntity {
  const PunchModel({
    required super.punchAt,
    required super.deviceId,
    super.rawPayload,
  });

  factory PunchModel.fromJson(Map<String, dynamic> json) {
    return PunchModel(
      punchAt: json['punch_at'] ?? '',
      deviceId: json['device_id'] ?? 0,
      rawPayload: json['raw_payload'],
    );
  }
}
