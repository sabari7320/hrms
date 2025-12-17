part of 'home_bloc.dart';

// class HomeState {
//   final int currentIndex;

//   const HomeState({this.currentIndex = 0});

//   HomeState copyWith({int? currentIndex}) {
//     print('homme state copyWith called with currentIndex: $currentIndex');
//     return HomeState(currentIndex: currentIndex ?? this.currentIndex);
//   }
// }

class HomeState extends Equatable {
  final int currentIndex;

  const HomeState({this.currentIndex = 0});

  HomeState copyWith({int? currentIndex}) {
    print('homme state copyWith called with currentIndex: $currentIndex');
    return HomeState(currentIndex: currentIndex ?? this.currentIndex);
  }

  @override
  // 🚨 THIS IS THE CRITICAL LINE:
  // If currentIndex is missing here, Bloc won't trigger a rebuild!
  List<Object?> get props => [currentIndex];
}
