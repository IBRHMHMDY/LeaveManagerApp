// lib/features/app_updates/presentation/screens/force_update_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:leave_manager/core/constants/app_spacing.dart';
import 'package:leave_manager/core/router/app_router.dart';
import 'package:leave_manager/core/utils/extensions/theme_extension.dart';
import 'package:leave_manager/core/utils/store_launcher_service.dart';
import 'package:leave_manager/features/app_updates/domain/entities/app_update_info.dart';
import 'package:leave_manager/shared/widgets/widgets.dart';
import 'package:package_info_plus/package_info_plus.dart';

class ForceUpdateScreen extends StatelessWidget {
  final AppUpdateInfo? info;
  const ForceUpdateScreen({super.key, this.info});
  static const String _defaultMessage =
      '.محتاج تحديث التطبيق عشان تكمل. التحديث بيحمى بياناتك وبيجيب آخر التعديلات';
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // the Android back button cannot skip this screen
      child: Scaffold(
        backgroundColor: context.colorScheme.surface,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(
                  Icons.system_update_rounded,
                  size: 100,
                  color: context.colorScheme.primary,
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'تحديث مطلوب',
                  style: context.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: context.colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  info?.releaseNotes ?? _defaultMessage,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxl),
                AppPrimaryButton(
                  label: 'تحديث الآن',
                  icon: Icons.download_rounded,
                  onPressed: () => _openStore(context),
                ),
                const SizedBox(height: AppSpacing.md),
                AppTextButton(
                  label: 'حاول تانى',
                  icon: Icons.refresh_rounded,
                  // Retry the whole request: the splash checks again
                  // and enters when the condition is fixed.
                  onPressed: () => context.go(AppRouter.splash, extra: true),
                ),
                const SizedBox(height: AppSpacing.xs),
                AppTextButton(
                  label: 'خروج',
                  foregroundColor: context.colorScheme.error,
                  onPressed: () => SystemNavigator.pop(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openStore(BuildContext context) async {
    final packageInfo = await PackageInfo.fromPlatform();
    final result = await StoreLauncherService().openStore(
      storeUrl: info?.storeUrl,
      packageName: packageInfo.packageName,
    );
    result.fold((failure) {
      if (!context.mounted) return;
      AppToast.showError(context, failure.message);
    }, (_) {});
  }
}
