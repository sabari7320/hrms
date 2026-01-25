import 'package:hrms/feature/dashboard/domain/entity/dashboard_entity.dart';

class DashboardDocumentsModel extends DashboardEntity {
  const DashboardDocumentsModel({super.documents});

  factory DashboardDocumentsModel.fromJson(Map<String, dynamic> json) {
    return DashboardDocumentsModel(
      documents: List<String>.from(json['documents'] ?? []),
    );
  }
}
