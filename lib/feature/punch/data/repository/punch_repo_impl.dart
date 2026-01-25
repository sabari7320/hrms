import 'package:hrms/feature/punch/data/dataresources/punch_api.dart';
import 'package:hrms/feature/punch/data/model/pucnch_model.dart';
import 'package:hrms/feature/punch/domain/entity/punch_entity.dart';
import 'package:hrms/feature/punch/domain/repository/punch_repository.dart';

class PunchRepositoryImpl implements PunchRepository {
  final PunchApi api;

  PunchRepositoryImpl(this.api);

  @override
  Future<List<PunchEntity>> getPunchHistory() async {
    print("Punch Repo Impl: Fetching Punch Logs");

    final List<PunchModel> response = await api.getPunchHistory();

    // Map list of models to list of entities
    return response
        .map(
          (model) => PunchEntity(
            punchAt: model.punchAt,
            deviceId: model.deviceId,
            rawPayload: model.rawPayload,
          ),
        )
        .toList();
  }
}
