part of 'punch_bloc.dart';

class PunchState {
  final bool loading;
  final List<PunchEntity> data;
  final String? error;

  const PunchState({this.loading = false, this.data = const [], this.error});

  PunchState copyWith({bool? loading, List<PunchEntity>? data, String? error}) {
    return PunchState(
      loading: loading ?? this.loading,
      data: data ?? this.data,
      error: error,
    );
  }
}
