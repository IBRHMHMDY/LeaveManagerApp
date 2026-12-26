// lib/core/utils/version_comparator.dart
/// Compares version numbers without any external package.
/// "1.4.1", "v1.4.1+9" and "1.4" are all read as numbers.
int compareVersions(String a, String b) {
  final left = _versionParts(a);
  final right = _versionParts(b);
  final length = left.length > right.length ? left.length : right.length;
  for (var i = 0; i < length; i++) {
    final x = i < left.length ? left[i] : 0;
    final y = i < right.length ? right[i] : 0;
    if (x != y) return x < y ? -1 : 1;
  }
  return 0;
}

/// True when the app version is lower than the server minimum.
/// A missing or empty minimum means no blocking.
bool isVersionBelowMinimum(String current, String? minimum) {
  if (minimum == null || minimum.trim().isEmpty) return false;
  return compareVersions(current, minimum) < 0;
}

List<int> _versionParts(String version) {
  var cleaned = version.trim().toLowerCase();
  if (cleaned.startsWith('v')) {
    cleaned = cleaned.substring(1);
  }
  cleaned = cleaned.split('+').first; // 1.4.1+9 -> 1.4.1
  cleaned = cleaned.split('-').first; // 1.4.1-beta -> 1.4.1
  return cleaned
      .split('.')
      .map((part) => int.tryParse(part.trim()) ?? 0)
      .toList();
}
