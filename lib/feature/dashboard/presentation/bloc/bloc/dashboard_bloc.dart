import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrms/core/permission/permissio_service.dart';
import 'package:hrms/feature/dashboard/domain/entity/dashboard_entity.dart';
import 'package:hrms/feature/dashboard/domain/usecase/get_attendance_count_usecase.dart';
import 'package:hrms/feature/dashboard/domain/usecase/get_documents_usecase.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final PermissionService permissionService;
  final GetAttendanceCountsUseCase getAttendance;
  final GetDashboardDocumentsUseCase getDocuments;

  DashboardBloc({
    required this.permissionService,
    required this.getAttendance,
    required this.getDocuments,
  }) : super(const DashboardState()) {
    on<DashboardStarted>(_onStarted);
    on<DownloadDocumentRequested>(_onDownloadRequested);
  }

  Future<void> _onStarted(
    DashboardStarted event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));

    //final granted = await permissionService.requestAll();
    // if (!granted) {
    //   print("Permissions not granted");
    //   emit(state.copyWith(isLoading: false, permissionsGranted: false));
    //   return;
    // }

    try {
      // 1. Check permissions first
      final granted = await permissionService.requestAll();

      // 2. Emit the permission status (don't return here if you want to keep going)
      emit(state.copyWith(permissionsGranted: granted));

      if (!granted) {
        print("Permissions not granted, but attempting fetch anyway...");
      }
      final results = await Future.wait([
        getAttendance(),

        //getDocuments()
      ]);
      print(
        "DashboardBloc: DashboardStarted event atteendance and documents fetched",
      );
      final attendance = results[0];
      //final documents = results[1];

      emit(
        state.copyWith(
          permissionsGranted: true,
          isLoading: false,
          data: DashboardEntity(
            leavesApproved: attendance.leavesApproved,
            leavesPending: attendance.leavesPending,
            todayIn: attendance.todayIn,
            todayOut: attendance.todayOut,
            // documents: documents.documents,
          ),
        ),
      );
    } catch (e) {
      print("attendance failed");
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onDownloadRequested(
    DownloadDocumentRequested event,
    Emitter<DashboardState> emit,
  ) async {
    emit(
      state.copyWith(
        isDownloading: true,
        downloadingFile: event.fileName,
        error: null,
      ),
    );

    // 🔜 next step: call download usecase (we'll add)
    await Future.delayed(const Duration(seconds: 1));

    emit(state.copyWith(isDownloading: false, downloadingFile: null));
  }
}
