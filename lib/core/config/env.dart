/// Build vaqtida beriladigan sozlamalar.
///
/// `flutter run --dart-define=API_URL=https://server.uz/api/v1`
/// Berilmasa — staging server ishlatiladi.
abstract final class Env {
  static const String stagingUrl = 'https://189-74-101-44.sslip.io/api/v1';

  static const String apiUrl =
      String.fromEnvironment('API_URL', defaultValue: stagingUrl);

  /// API manzili (oxiridagi `/` siz).
  static String get baseUrl =>
      apiUrl.endsWith('/') ? apiUrl.substring(0, apiUrl.length - 1) : apiUrl;

  /// Server ildizi (`https://server.uz`) — rasm URL'lari nisbiy kelsa
  /// shunga qo'shiladi.
  static String get origin {
    final uri = Uri.parse(baseUrl);
    return '${uri.scheme}://${uri.authority}';
  }

  /// Nisbiy yo'lni to'liq URL ga aylantiradi: `/media/a.jpg` →
  /// `https://server.uz/media/a.jpg`.
  static String? mediaUrl(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http://') || path.startsWith('https://')) return path;
    return path.startsWith('/') ? '$origin$path' : '$origin/$path';
  }
}
