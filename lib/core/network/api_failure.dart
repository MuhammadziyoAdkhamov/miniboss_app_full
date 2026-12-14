import 'package:dio/dio.dart';

/// Server yoki tarmoqdan kelgan xatoning turi.
///
/// Server xatosi `{ "error": { "code", "message", "details" } }` formatida
/// keladi. UI faqat shu tiplar bilan ishlaydi, `DioException` ni ko'rmaydi.
sealed class ApiFailure implements Exception {
  const ApiFailure(this.message, {this.code});

  /// Foydalanuvchiga ko'rsatiladigan matn.
  final String message;

  /// Server bergan barqaror kod (masalan, `INSUFFICIENT_STOCK`).
  final String? code;

  @override
  String toString() => '$runtimeType($code): $message';
}

/// Internet yo'q yoki so'rov vaqti tugadi. Shu holatda qayta urinish
/// xuddi shu Idempotency-Key bilan yuboriladi.
final class NetworkFailure extends ApiFailure {
  const NetworkFailure() : super("Internet yo'q. Qayta urinib ko'ring");
}

/// 401 — refresh ham ishlamadi, login ekraniga qaytiladi.
final class UnauthorizedFailure extends ApiFailure {
  const UnauthorizedFailure(super.message, {super.code});
}

/// 403 — rolga ruxsat yo'q.
final class ForbiddenFailure extends ApiFailure {
  const ForbiddenFailure() : super("Bu amalga ruxsatingiz yo'q");
}

/// 429 — urinishlar ko'p.
final class RateLimitedFailure extends ApiFailure {
  const RateLimitedFailure() : super("15 daqiqadan keyin urinib ko'ring");
}

/// 422 yoki 409 — biznes qoida buzildi. [fieldErrors] maydon nomi →
/// xato matni ko'rinishida, forma shu maydon ostida ko'rsatadi.
final class ValidationFailure extends ApiFailure {
  const ValidationFailure(
    super.message, {
    super.code,
    this.fieldErrors = const {},
    this.statusCode = 422,
  });

  final Map<String, String> fieldErrors;
  final int statusCode;
}

/// 404.
final class NotFoundFailure extends ApiFailure {
  const NotFoundFailure(super.message, {super.code});
}

/// 5xx.
final class ServerFailure extends ApiFailure {
  const ServerFailure() : super("Serverda xato, keyinroq urinib ko'ring");
}

/// Kutilmagan holat (javob formati noto'g'ri va hokazo).
final class UnknownFailure extends ApiFailure {
  const UnknownFailure(super.message);
}

/// [DioException] ni [ApiFailure] ga aylantiradi. Faqat tarmoq qatlami
/// chaqiradi.
ApiFailure mapDioException(DioException e) {
  const networkTypes = {
    DioExceptionType.connectionError,
    DioExceptionType.connectionTimeout,
    DioExceptionType.sendTimeout,
    DioExceptionType.receiveTimeout,
  };
  if (networkTypes.contains(e.type)) return const NetworkFailure();
  if (e.type == DioExceptionType.cancel) {
    return const UnknownFailure("So'rov bekor qilindi");
  }
  final error = e.error;
  if (error is ApiFailure) return error;

  final response = e.response;
  if (response == null) return const NetworkFailure();

  final status = response.statusCode ?? 0;
  final body = response.data;
  String message = 'Xatolik yuz berdi';
  String? code;
  Object? details;
  if (body is Map && body['error'] is Map) {
    final err = body['error'] as Map;
    message = (err['message'] as String?) ?? message;
    code = err['code'] as String?;
    details = err['details'];
  }

  if (status == 401) return UnauthorizedFailure(message, code: code);
  if (status == 403) return const ForbiddenFailure();
  if (status == 404) return NotFoundFailure(message, code: code);
  if (status == 429) return const RateLimitedFailure();
  if (status == 409 || status == 422 || status == 400) {
    return ValidationFailure(
      message,
      code: code,
      fieldErrors: _parseFieldErrors(details, message),
      statusCode: status,
    );
  }
  if (status >= 500) return const ServerFailure();
  return UnknownFailure(message);
}

/// `details` bir necha ko'rinishda kelishi mumkin:
/// * `{"fields": [{"field": "kg", "message": "..."}]}` (backend standarti);
/// * `{"fields": {"kg": "..."}}`;
/// * `{"field": "kg", ...}` — xabar umumiy `message` dan olinadi.
Map<String, String> _parseFieldErrors(Object? details, String message) {
  if (details is! Map) return const {};
  final result = <String, String>{};
  final field = details['field'];
  if (field is String) result[field] = message;
  final fields = details['fields'];
  if (fields is Map) {
    fields.forEach((key, value) {
      if (key is String && value is String) result[key] = value;
    });
  } else if (fields is List) {
    for (final f in fields) {
      if (f is Map && f['field'] is String) {
        result[f['field'] as String] =
            f['message'] is String ? f['message'] as String : message;
      }
    }
  }
  return result;
}
