// lib/features/app_updates/presentation/screens/maintenance_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:leave_manager/core/constants/app_spacing.dart';
import 'package:leave_manager/core/router/app_router.dart';
import 'package:leave_manager/core/utils/extensions/theme_extension.dart';
import 'package:leave_manager/features/app_updates/domain/entities/app_update_info.dart';
import 'package:leave_manager/shared/widgets/widgets.dart';

/// Maintenance screen: the maintenance text and a retry button only.
/// No store button and no update wording, so maintenance stays maintenance.
class MaintenanceScreen extends StatelessWidget {
  final AppUpdateInfo? info;
  const MaintenanceScreen({super.key, this.info});
  static const String _defaultMessage =
      'جارى تحديث التطبيق الآن ثم سنعود للعمل قريبا';
  @override
  Widget build(BuildContext context) {
    final message = info?.maintenanceMessage ?? _defaultMessage;
    return PopScope(
      canPop: false, // no way back to a screen underneath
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
                  Icons.build_circle_outlined,
                  size: 100,
                  color: context.colorScheme.primary,
                ),
                const SizedBox(height: AppSpacing.xl),
                Text(
                  'التطبيق تحت الصيانه',
                  style: context.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: context.colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  message,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xxl),
                AppPrimaryButton(
                  label: 'حاول تانى',
                  icon: Icons.refresh_rounded,
                  // Retry the whole request: the splash checks again
                  // and enters when maintenance is over.
                  onPressed: () => context.go(AppRouter.splash, extra: true),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
