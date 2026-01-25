class PunchEntity {
  final String punchAt;
  final int deviceId;
  final String? rawPayload;

  const PunchEntity({
    required this.punchAt,
    required this.deviceId,
    this.rawPayload,
  });
}
