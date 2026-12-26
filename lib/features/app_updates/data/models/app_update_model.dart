// lib/features/app_updates/data/models/app_update_model.dart
import 'package:leave_manager/features/app_updates/domain/entities/app_update_info.dart';

/// Reads the /init-config response.
/// These are the exact keys the panel returns inside the "data" object.
class AppUpdateModel extends AppUpdateInfo {
  const AppUpdateModel({
    super.isMaintenance,
    super.needsForceUpdate,
    super.needsOptionalUpdate,
    super.maintenanceMessage,
    super.releaseNotes,
    super.storeUrl,
    super.minRequiredVersion,
  });
  factory AppUpdateModel.fromJson(Map<String, dynamic> json) {
    return AppUpdateModel(
      isMaintenance: _toBool(json['is_maintenance']),
      needsForceUpdate: _toBool(json['needs_force_update']),
      needsOptionalUpdate: _toBool(json['needs_optional_update']),
      maintenanceMessage: _toText(json['maintenance_message']),
      releaseNotes: _toText(json['release_notes']),
      storeUrl: _toText(json['store_url']),
      minRequiredVersion: _toText(json['min_required_version']),
    );
  }

  /// Accepts true/false, 1/0 or "true" so a wrong type cannot break the app.
  static bool _toBool(dynamic value) {
    if (value is bool) return value;
    if (value is num) return value != 0;
    return value?.toString().toLowerCase() == 'true';
  }

  /// Any empty text or null becomes null, so screens fall back to their text.
  static String? _toText(dynamic value) {
    final text = value?.toString().trim();
    if (text == null || text.isEmpty) return null;
    return text;
  }
}
