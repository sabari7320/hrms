part of 'dashboard_bloc.dart';



class DashboardState extends Equatable {
  final bool isLoading;
  final bool permissionsGranted;
  final DashboardEntity? data;

  // document download
  final bool isDownloading;
  final String? downloadingFile;
  final String? error;

  const DashboardState({
    this.isLoading = false,
    this.permissionsGranted = false,
    this.data,
    this.isDownloading = false,
    this.downloadingFile,
    this.error,
  });

  DashboardState copyWith({
    bool? isLoading,
    bool? permissionsGranted,
    DashboardEntity? data,
    bool? isDownloading,
    String? downloadingFile,
    String? error,
  }) {
    return DashboardState(
      isLoading: isLoading ?? this.isLoading,
      permissionsGranted: permissionsGranted ?? this.permissionsGranted,
      data: data ?? this.data,
      isDownloading: isDownloading ?? this.isDownloading,
      downloadingFile: downloadingFile,
      error: error,
    );
  }

  @override
  List<Object?> get props => [
        isLoading,
        permissionsGranted,
        data,
        isDownloading,
        downloadingFile,
        error,
      ];
}

