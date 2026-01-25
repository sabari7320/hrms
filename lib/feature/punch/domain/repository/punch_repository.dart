import '../entity/punch_entity.dart';

abstract class PunchRepository {
  Future<List<PunchEntity>> getPunchHistory();
}
