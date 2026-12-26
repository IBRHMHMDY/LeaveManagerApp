// lib/features/app_updates/presentation/cubit/app_update_cubit.dart
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:leave_manager/core/services/device_identity_service.dart';
import 'package:leave_manager/core/utils/version_comparator.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:leave_manager/features/app_updates/domain/entities/app_update_info.dart';
import 'package:leave_manager/features/app_updates/domain/usecases/check_update_usecase.dart';
import 'app_update_state.dart';

@injectable
class AppUpdateCubit extends Cubit<AppUpdateState> {
  final CheckUpdateUseCase _checkUpdateUseCase;
  final DeviceIdentityService _deviceIdentityService;
  AppUpdateCubit(this._checkUpdateUseCase, this._deviceIdentityService)
    : super(AppUpdateInitial());
  // Version number only, for the settings screen.
  Future<void> fetchVersionOnly() async {
    emit(AppUpdateLoading());
    final packageInfo = await PackageInfo.fromPlatform();
    emit(AppVersionLoaded(version: packageInfo.version));
  }

  // Reads the server state and emits exactly one state for it.
  Future<void> checkForUpdates() async {
    emit(AppUpdateLoading());
    final packageInfo = await PackageInfo.fromPlatform();
    final currentVersion = packageInfo.version;
    final osType = Platform.isAndroid ? 'android' : 'ios';
    final deviceId = await _deviceIdentityService.getDeviceId();
    final result = await _checkUpdateUseCase(
      CheckUpdateParams(
        currentVersion: currentVersion,
        osType: osType,
        deviceId: deviceId,
      ),
    );
    result.fold(
      (failure) {
        // Request failed: one Arabic message, the app continues as before.
        // The original text goes to the log for troubleshooting only.
        debugPrint('Update check failed: ${failure.message}');
        emit(const AppUpdateError('.تعذر فحص التحديثات'));
        emit(AppVersionLoaded(version: currentVersion));
      },
      (info) {
        final guarded = _guardForceUpdate(info, currentVersion);
        if (guarded.isMaintenance) {
          emit(AppMaintenance(guarded));
        } else if (guarded.needsForceUpdate) {
          emit(AppForceUpdate(guarded));
        } else if (guarded.needsOptionalUpdate) {
          emit(AppOptionalUpdate(guarded));
        } else {
          emit(AppVersionLoaded(version: currentVersion));
        }
      },
    );
  }

  /// Local check before blocking: block only when the app version is really
  /// below min_required_version from the same response. A stale or wrong flag,
  /// or a missing minimum, means the app continues normally.
  AppUpdateInfo _guardForceUpdate(AppUpdateInfo info, String currentVersion) {
    if (!info.needsForceUpdate) return info;
    if (isVersionBelowMinimum(currentVersion, info.minRequiredVersion)) {
      return info;
    }
    return info.copyWith(needsForceUpdate: false);
  }
}
