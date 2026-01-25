import 'package:bloc/bloc.dart';

import 'package:hrms/feature/punch/domain/entity/punch_entity.dart';
import 'package:hrms/feature/punch/domain/usecase/punch_usecase.dart';

part 'punch_event.dart';
part 'punch_state.dart';

class PunchBloc extends Bloc<PunchEvent, PunchState> {
  final GetPunchHistoryUseCase getPunches;

  PunchBloc(this.getPunches) : super(const PunchState()) {
    on<LoadPunches>(_onLoad);
  }

  Future<void> _onLoad(LoadPunches event, Emitter<PunchState> emit) async {
    emit(state.copyWith(loading: true));

    try {
      final data = await getPunches();
      emit(state.copyWith(loading: false, data: data));
    } catch (e) {
      emit(state.copyWith(loading: false, error: e.toString()));
    }
  }
}
