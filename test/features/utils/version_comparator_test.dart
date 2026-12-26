// test/core/utils/version_comparator_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:leave_manager/core/utils/version_comparator.dart';

void main() {
  group('compareVersions', () {
    test('older version is lower', () {
      expect(compareVersions('1.4.1', '1.4.2'), -1);
    });
    test('same version is zero', () {
      expect(compareVersions('1.4.1', '1.4.1'), 0);
    });
    test('newer version is higher', () {
      expect(compareVersions('1.4.2', '1.4.1'), 1);
    });
    test('1.4 equals 1.4.0', () {
      expect(compareVersions('1.4', '1.4.0'), 0);
    });
    test('build number after + is ignored', () {
      expect(compareVersions('1.4.1+9', '1.4.1'), 0);
    });
    test('leading v is ignored', () {
      expect(compareVersions('v1.4.1', '1.4.1'), 0);
    });
    test('10 is higher than 9, not string compare', () {
      expect(compareVersions('1.10.0', '1.9.9'), 1);
    });
    test('2.0 is higher than 1.9.9', () {
      expect(compareVersions('2.0', '1.9.9'), 1);
    });
  });
  group('isVersionBelowMinimum', () {
    test('below the minimum', () {
      expect(isVersionBelowMinimum('1.4.1', '1.4.2'), isTrue);
    });
    test('equal to the minimum: no block', () {
      expect(isVersionBelowMinimum('1.4.1', '1.4.1'), isFalse);
    });
    test('above the minimum: no block', () {
      expect(isVersionBelowMinimum('1.5.0', '1.4.2'), isFalse);
    });
    test('no minimum: no block', () {
      expect(isVersionBelowMinimum('1.4.1', null), isFalse);
    });
    test('empty minimum: no block', () {
      expect(isVersionBelowMinimum('1.4.1', ' '), isFalse);
    });
  });
}
