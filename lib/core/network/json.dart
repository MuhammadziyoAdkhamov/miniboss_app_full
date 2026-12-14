/// JSON dan xavfsiz o'qish uchun yordamchilar. `strict-casts` yoqilgan,
/// shuning uchun har bir maydon shu funksiyalar orqali o'qiladi.
library;

int asInt(Object? v, {int fallback = 0}) {
  if (v is int) return v;
  if (v is num) return v.round();
  if (v is String) return int.tryParse(v) ?? fallback;
  return fallback;
}

int? asIntOrNull(Object? v) => v == null ? null : asInt(v);

double asDouble(Object? v, {double fallback = 0}) {
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v) ?? fallback;
  return fallback;
}

double? asDoubleOrNull(Object? v) => v == null ? null : asDouble(v);

String asString(Object? v, {String fallback = ''}) {
  if (v is String) return v;
  if (v == null) return fallback;
  return v.toString();
}

String? asStringOrNull(Object? v) {
  if (v == null) return null;
  final s = asString(v);
  return s.isEmpty ? null : s;
}

bool asBool(Object? v, {bool fallback = false}) {
  if (v is bool) return v;
  if (v is num) return v != 0;
  if (v is String) return v == 'true' || v == '1';
  return fallback;
}

DateTime asDate(Object? v) {
  if (v is String) return DateTime.tryParse(v) ?? DateTime(1970);
  return DateTime(1970);
}

DateTime? asDateOrNull(Object? v) => v is String ? DateTime.tryParse(v) : null;

Map<String, dynamic> asMap(Object? v) {
  if (v is Map<String, dynamic>) return v;
  if (v is Map) return v.map((k, val) => MapEntry(k.toString(), val));
  return <String, dynamic>{};
}

List<Map<String, dynamic>> asList(Object? v) {
  if (v is! List) return const [];
  return [for (final e in v) asMap(e)];
}

List<String> asStringList(Object? v) {
  if (v is! List) return const [];
  return [for (final e in v) asString(e)];
}

/// Faqat sana: `2026-12-14`.
String dateOnly(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

/// Oy kaliti: `2026-12`.
String monthKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}';
