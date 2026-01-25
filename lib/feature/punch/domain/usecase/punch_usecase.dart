import '../entity/punch_entity.dart';
import '../repository/punch_repository.dart';

class GetPunchHistoryUseCase {
  final PunchRepository repository;

  GetPunchHistoryUseCase(this.repository);

  Future<List<PunchEntity>> call() async {
    return await repository.getPunchHistory();
  }
}
