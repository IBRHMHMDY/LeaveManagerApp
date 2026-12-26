// lib/core/utils/store_launcher_service.dart
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:leave_manager/core/errors/failures.dart';
import 'package:url_launcher/url_launcher.dart';

@lazySingleton
class StoreLauncherService {
  /// Opens the app page on Play by package name (the old behaviour).
  Future launchPlayStore({required String appId}) async {
    return openStore(packageName: appId);
  }

  /// Opens store_url when present, otherwise the app page on Play
  /// by package name.
  Future<Either<Failure, Unit>> openStore({
    String? storeUrl,
    required String packageName,
  }) async {
    final hasStoreUrl = storeUrl != null && storeUrl.trim().isNotEmpty;
    final target = hasStoreUrl
        ? storeUrl.trim()
        : 'https://play.google.com/store/apps/details?id=$packageName';
    final uri = Uri.tryParse(target);
    if (uri == null) {
      return const Left(ServerFailure('رابط المتجر غير صالح'));
    }
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (launched) {
        return const Right(unit);
      }
      return const Left(ServerFailure('تعذر فتح متجر التطبيقات'));
    } catch (e) {
      debugPrint('Store Launcher Error: $e');
      return const Left(ServerFailure('حدث خطا غير متوقع اثناء فتح المتجر'));
    }
  }
}
