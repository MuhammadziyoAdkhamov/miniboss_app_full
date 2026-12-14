/// `@JsonKey(fromJson: ...)` uchun o'quvchilar.
///
/// `json_serializable` bitta argumentli funksiya kutadi; bular
/// [json.dart] dagi yumshoq o'quvchilarni o'raydi — server `"12"`, `null`
/// yoki kalitni umuman yubormasa ham model qurilaveradi.
library;

import '../config/env.dart';
import '../domain/enums.dart';
import 'json.dart';

int jInt(Object? v) => asInt(v);
int? jIntN(Object? v) => asIntOrNull(v);
double jDouble(Object? v) => asDouble(v);
double? jDoubleN(Object? v) => asDoubleOrNull(v);
String jString(Object? v) => asString(v);

/// Bo'sh nom o'rniga `—`.
String jStringDash(Object? v) => asString(v, fallback: '—');

/// Bo'sh satr ham `null`.
String? jStringN(Object? v) => asStringOrNull(v);
bool jBool(Object? v) => asBool(v);

/// Kalit kelmasa `true` (masalan, `is_active`, `enabled`).
bool jBoolTrue(Object? v) => asBool(v, fallback: true);
DateTime jDate(Object? v) => asDate(v);
DateTime? jDateN(Object? v) => asDateOrNull(v);
Map<String, dynamic> jMap(Object? v) => asMap(v);

/// Nisbiy rasm yo'lini to'liq manzilga aylantiradi.
String? jMediaUrl(Object? v) => Env.mediaUrl(asStringOrNull(v));

Role jRole(Object? v) => Role.fromWire(asString(v));
Position jPosition(Object? v) => Position.fromWire(asString(v));
Stage jStage(Object? v) => Stage.fromWire(asString(v));
Currency jCurrency(Object? v) => Currency.fromWire(asString(v));
