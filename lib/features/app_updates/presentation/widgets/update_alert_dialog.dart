// lib/features/app_updates/presentation/widgets/update_alert_dialog.dart
import 'package:flutter/material.dart';
import 'package:leave_manager/core/constants/app_spacing.dart';
import 'package:leave_manager/core/utils/extensions/theme_extension.dart';
import 'package:leave_manager/core/utils/store_launcher_service.dart';
import 'package:leave_manager/shared/widgets/widgets.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Optional update dialog.
/// "Later" or any other dismissal closes the dialog only, and the app
/// continues normally. Nothing is stored, so it shows again next open.
class UpdateAlertDialog extends StatelessWidget {
  final String? message;
  final String? storeUrl;
  const UpdateAlertDialog({super.key, this.message, this.storeUrl});
  static const String _defaultMessage =
      'يتوفر اصدار جديد من التطبيق يحتوى على تحسينات اضافيه، هل تود التحديث الآن ؟';
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: context.colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.lg),
      title: Row(
        children: [
          Icon(Icons.system_update_rounded, color: context.colorScheme.primary),
          const SizedBox(width: AppSpacing.sm),
          Text(
            'يتوفر تحديث',
            style: context.textTheme.titleLarge?.copyWith(
              color: context.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
      content: Text(
        message ?? _defaultMessage,
        style: context.textTheme.bodyMedium?.copyWith(
          color: context.colorScheme.onSurfaceVariant,
          height: 1.5,
        ),
      ),
      actionsAlignment: MainAxisAlignment.end,
      actions: [
        AppTextButton(
          label: 'لاحقا',
          foregroundColor: context.colorScheme.onSurfaceVariant,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppPrimaryButton(
          label: 'تحديث',
          onPressed: () {
            Navigator.of(context).pop();
            _openStore();
          },
        ),
      ],
    );
  }

  Future<void> _openStore() async {
    final packageInfo = await PackageInfo.fromPlatform();
    await StoreLauncherService().openStore(
      storeUrl: storeUrl,
      packageName: packageInfo.packageName,
    );
  }
}
