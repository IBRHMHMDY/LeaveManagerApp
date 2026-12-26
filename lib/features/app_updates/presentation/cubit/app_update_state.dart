// lib/features/app_updates/presentation/cubit/app_update_state.dart
import 'package:equatable/equatable.dart';
import 'package:leave_manager/features/app_updates/domain/entities/app_update_info.dart';

abstract class AppUpdateState extends Equatable {
  const AppUpdateState();
  @override
  List<Object?> get props => [];
}

class AppUpdateInitial extends AppUpdateState {}

class AppUpdateLoading extends AppUpdateState {}

/// Current version number, used by the splash and the settings screen.
class AppVersionLoaded extends AppUpdateState {
  final String version;
  const AppVersionLoaded({required this.version});
  @override
  List<Object?> get props => [version];
}

/// Maintenance: goes to the maintenance screen, never to an update screen.
class AppMaintenance extends AppUpdateState {
  final AppUpdateInfo info;
  const AppMaintenance(this.info);
  @override
  List<Object?> get props => [info];
}

/// Forced update: goes to the block screen.
class AppForceUpdate extends AppUpdateState {
  final AppUpdateInfo info;
  const AppForceUpdate(this.info);
  @override
  List<Object?> get props => [info];
}

/// Optional update: opens a dialog, and the app continues after it.
class AppOptionalUpdate extends AppUpdateState {
  final AppUpdateInfo info;
  const AppOptionalUpdate(this.info);
  @override
  List<Object?> get props => [info];
}

/// Update check failed: the app continues normally with a warning.
class AppUpdateError extends AppUpdateState {
  final String message;
  const AppUpdateError(this.message);
  @override
  List<Object?> get props => [message];
}
