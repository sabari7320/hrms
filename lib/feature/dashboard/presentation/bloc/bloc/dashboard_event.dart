part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

/// Called once when dashboard page opens
class DashboardStarted extends DashboardEvent {}

/// User tapped a document
class DownloadDocumentRequested extends DashboardEvent {
  final String documentKey;
  final String fileName;

  const DownloadDocumentRequested({
    required this.documentKey,
    required this.fileName,
  });

  @override
  List<Object?> get props => [documentKey, fileName];
}
