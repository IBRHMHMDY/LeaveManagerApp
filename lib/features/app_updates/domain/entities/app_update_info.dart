// lib/features/app_updates/domain/entities/app_update_info.dart
import 'package:equatable/equatable.dart';

/// The state returned by /init-config after the app has checked it.
/// Each state has its own screen, and no state turns into another one.
class AppUpdateInfo extends Equatable {
  /// Maintenance mode: a maintenance screen, never an update.
  final bool isMaintenance;

  /// App version is below the minimum: block screen.
  final bool needsForceUpdate;

  /// A newer version exists but it is not mandatory: dialog.
  final bool needsOptionalUpdate;

  /// Maintenance text written in the panel.
  final String? maintenanceMessage;

  /// Release notes shown on the block screen or in the dialog.
  final String? releaseNotes;

  /// Store page URL coming from the panel.
  final String? storeUrl;

  /// Minimum version, used for the local check inside the app.
  final String? minRequiredVersion;
  const AppUpdateInfo({
    this.isMaintenance = false,
    this.needsForceUpdate = false,
    this.needsOptionalUpdate = false,
    this.maintenanceMessage,
    this.releaseNotes,
    this.storeUrl,
    this.minRequiredVersion,
  });

  /// The states that stop the user: maintenance or a forced update.
  bool get isBlocking => isMaintenance || needsForceUpdate;
  AppUpdateInfo copyWith({
    bool? isMaintenance,
    bool? needsForceUpdate,
    bool? needsOptionalUpdate,
  }) {
    return AppUpdateInfo(
      isMaintenance: isMaintenance ?? this.isMaintenance,
      needsForceUpdate: needsForceUpdate ?? this.needsForceUpdate,
      needsOptionalUpdate: needsOptionalUpdate ?? this.needsOptionalUpdate,
      maintenanceMessage: maintenanceMessage,
      releaseNotes: releaseNotes,
      storeUrl: storeUrl,
      minRequiredVersion: minRequiredVersion,
    );
  }

  @override
  List<Object?> get props => [
    isMaintenance,
    needsForceUpdate,
    needsOptionalUpdate,
    maintenanceMessage,
    releaseNotes,
    storeUrl,
    minRequiredVersion,
  ];
}
