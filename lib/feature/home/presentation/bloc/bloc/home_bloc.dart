import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeState()) {
    on<TabChanged>((event, emit) {
      print('Handling TabChanged event: switching to index ${event.index}');
      emit(state.copyWith(currentIndex: event.index));
    });
  }
}
