import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

import 'api_failure.dart';
import 'json.dart';

/// Sahifalab kelgan ro'yxat. Backend `{ "items": [...], "total": 123 }`
/// qaytaradi; sahifa va limit so'rovdan olinadi.
class PageResult<T> {
  const PageResult({
    required this.items,
    required this.page,
    required this.limit,
    required this.total,
  });

  final List<T> items;
  final int page;
  final int limit;
  final int total;

  /// Yana sahifa bormi.
  bool get hasMore => page * limit < total;

  static PageResult<T> fromJson<T>(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) itemFromJson, {
    required int page,
    required int limit,
  }) {
    final items = asList(json['items']).map(itemFromJson).toList();
    return PageResult(
      items: items,
      page: asInt(json['page'], fallback: page),
      limit: asInt(json['limit'], fallback: limit),
      total: asInt(json['total'], fallback: items.length),
    );
  }
}

/// Dio ustidagi yupqa qatlam: JSON ni qaytaradi, xatoni [ApiFailure] ga
/// aylantiradi.
///
/// Backend talabi: `/auth/*` dan tashqari barcha POST so'rovlarda
/// `Idempotency-Key` majburiy. Forma o'z kalitini beradi (qayta urinishda
/// xuddi shu kalit ketadi); bermasa — yangi UUID yaratiladi.
class ApiClient {
  ApiClient(this._dio, {this.onNetworkResult});

  final Dio _dio;

  /// Har bir javobdan keyin chaqiriladi: `true` — internet bor,
  /// `false` — tarmoq xatosi. "Internet yo'q" chizig'i shundan yonadi.
  final void Function(bool online)? onNetworkResult;

  static const pageSize = 20;

  static String newKey() => const Uuid().v4();

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, Object?>? query,
  }) {
    return _send(() => _dio.get<Object?>(path, queryParameters: _clean(query)));
  }

  /// Ro'yxat qaytaradigan endpoint (oddiy massiv yoki `{items: [...]}`).
  Future<List<Map<String, dynamic>>> getList(
    String path, {
    Map<String, Object?>? query,
  }) async {
    final json = await get(path, query: query);
    return asList(json['items']);
  }

  Future<PageResult<T>> getPage<T>(
    String path, {
    required int page,
    required T Function(Map<String, dynamic>) fromJson,
    Map<String, Object?>? query,
    int limit = pageSize,
  }) async {
    final json = await get(
      path,
      query: {...?query, 'page': page, 'limit': limit},
    );
    return PageResult.fromJson(json, fromJson, page: page, limit: limit);
  }

  /// Sahifadagi barcha elementlarni bir so'rovda olish (yig'indilar uchun).
  Future<List<Map<String, dynamic>>> getAll(
    String path, {
    Map<String, Object?>? query,
    int limit = 500,
  }) async {
    // Server bir sahifada ko'pi bilan 500 ta beradi — `total` ga yetguncha
    // sahifalab olamiz, aks holda hisob-kitoblar jimgina kesilib qolardi.
    final items = <Map<String, dynamic>>[];
    for (var page = 1; page <= maxPages; page++) {
      final json = await get(path, query: {...?query, 'page': page, 'limit': limit});
      final chunk = asList(json['items']);
      items.addAll(chunk);
      final total = json['total'];
      if (chunk.length < limit || (total is int && items.length >= total)) break;
    }
    return items;
  }

  /// getAll uchun xavfsizlik chegarasi (500 × 40 = 20 000 yozuv).
  static const maxPages = 40;

  Future<Map<String, dynamic>> post(
    String path, {
    Object? data,
    String? idempotencyKey,
  }) {
    final key = path.startsWith('/auth/') ? null : (idempotencyKey ?? newKey());
    return _send(
      () => _dio.post<Object?>(path, data: data, options: _writeOptions(key)),
    );
  }

  Future<Map<String, dynamic>> patch(
    String path, {
    Object? data,
    String? idempotencyKey,
  }) {
    return _send(
      () => _dio.patch<Object?>(
        path,
        data: data,
        options: _writeOptions(idempotencyKey),
      ),
    );
  }

  Future<Map<String, dynamic>> put(
    String path, {
    Object? data,
    String? idempotencyKey,
  }) {
    return _send(
      () => _dio.put<Object?>(
        path,
        data: data,
        options: _writeOptions(idempotencyKey),
      ),
    );
  }

  Future<Map<String, dynamic>> delete(String path) {
    return _send(() => _dio.delete<Object?>(path));
  }

  Options _writeOptions(String? key) {
    return Options(headers: {'Idempotency-Key': ?key});
  }

  Map<String, Object?>? _clean(Map<String, Object?>? query) {
    if (query == null) return null;
    return {
      for (final e in query.entries)
        if (e.value != null && e.value != '') e.key: e.value,
    };
  }

  Future<Map<String, dynamic>> _send(
    Future<Response<Object?>> Function() request,
  ) async {
    try {
      final response = await request();
      onNetworkResult?.call(true);
      final data = response.data;
      if (data is Map<String, dynamic>) return data;
      if (data is Map) return asMap(data);
      if (data is List) return {'items': data};
      return const {};
    } on DioException catch (e) {
      final failure = mapDioException(e);
      onNetworkResult?.call(failure is! NetworkFailure);
      throw failure;
    }
  }
}
