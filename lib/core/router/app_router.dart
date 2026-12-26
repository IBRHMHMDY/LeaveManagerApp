// lib/core/router/app_router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:leave_manager/features/app_updates/presentation/screens/force_update_screen.dart';
import 'package:leave_manager/features/holidays/domain/entities/holiday_entity.dart';
import 'package:leave_manager/features/holidays/presentation/screens/holidays_screen.dart';
import 'package:leave_manager/features/home/presentation/screens/home_screen.dart';
import 'package:leave_manager/features/layout/presentation/screens/main_layout.dart';
import 'package:leave_manager/features/leaves/presentation/screens/leave_screen.dart';
import 'package:leave_manager/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:leave_manager/features/rest_allowances/presentation/screens/rest_allowances_screen.dart';
import 'package:leave_manager/features/settings/presentation/screens/settings_screen.dart';
import 'package:leave_manager/features/settings/presentation/widgets/settings_header.dart';
import 'package:leave_manager/features/splash/presentation/screens/splash_screen.dart';
import 'package:leave_manager/features/app_updates/domain/entities/app_update_info.dart';
import 'package:leave_manager/features/app_updates/presentation/screens/maintenance_screen.dart';

/// مفتاح الملاحة الجذري للتطبيق لفتح الشاشات المستقلة فوق BottomNavigationBar.
final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'root',
);

/// الموجه المركزي للتطبيق (GoRouter) وفق معايير AMD 2026.
abstract final class AppRouter {
  /// مسار شاشة البداية.
  static const String splash = '/';

  /// مسار الشاشة الرئيسية.
  static const String home = '/home';

  /// مسار شاشة الإجازات.
  static const String leaves = '/leaves';

  /// مسار شاشة العطلات الرسمية.
  static const String holidays = '/holidays';

  /// مسار شاشة بدلات الراحة.
  static const String restAllowances = '/rest_allowances';

  /// مسار شاشة الإعدادات.
  static const String settings = '/settings';

  /// مسار شاشة الإعداد لأول مرة.
  static const String setup = '/setup';

  /// مسار شاشة سجل الإشعارات .
  static const String notifications = '/notifications';

  static const String forceUpdate = '/force-update';

  /// Maintenance screen route.
  static const String maintenance = '/maintenance';

  /// إعدادات GoRouter شاملة كافة المسارات والـ StatefulShellRoute.
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) {
          // extra = true means retry: skip the long splash delay.
          final fastBoot = state.extra == true;
          return SplashScreen(fastBoot: fastBoot);
        },
      ),
      GoRoute(
        path: setup,
        builder: (context, state) => const Scaffold(
          appBar: SettingsHeader(),
          body: SettingsScreen(isFirstTime: true),
        ),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: holidays,
        builder: (context, state) => const HolidaysScreen(),
      ),
      GoRoute(
        parentNavigatorKey: _rootNavigatorKey,
        path: notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: maintenance,
        builder: (context, state) {
          final info = state.extra is AppUpdateInfo
              ? state.extra as AppUpdateInfo
              : null;
          return MaintenanceScreen(info: info);
        },
      ),
      GoRoute(
        path: forceUpdate,
        builder: (context, state) {
          // The full update state comes from the splash.
          final info = state.extra is AppUpdateInfo
              ? state.extra as AppUpdateInfo
              : null;
          return ForceUpdateScreen(info: info);
        },
      ),
      // Bottom Navigation StatefulShellRoute
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainLayout(navigationShell: navigationShell);
        },
        branches: [
          // Branch (0): Home
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          // Branch (1): Leaves
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: leaves,
                builder: (context, state) => const LeaveScreen(),
              ),
            ],
          ),
          // Branch (2): Rest Allowances
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: restAllowances,
                builder: (context, state) {
                  final holiday = state.extra is Holiday
                      ? state.extra as Holiday
                      : null;
                  return RestAllowancesScreen(initialHoliday: holiday);
                },
              ),
            ],
          ),
          // Branch (3): Settings
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: settings,
                builder: (context, state) {
                  final isFirstTime = state.extra is bool
                      ? state.extra as bool
                      : false;
                  return SettingsScreen(isFirstTime: isFirstTime);
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
