import 'dart:async';

import 'package:dio/dio.dart';

import '../auth/token_storage.dart';

/// Har bir so'rovga `Authorization: Bearer` qo'shadi va 401 da tokenni
/// yangilaydi.
///
/// Bir vaqtda bir nechta 401 kelsa, `/auth/refresh` faqat bir marta
/// chaqiriladi — qolgan so'rovlar shu [_refreshing] Future ni kutadi.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.storage,
    required this.dio,
    required this.onSessionExpired,
  });

  final TokenStorage storage;

  /// Asosiy Dio — muvaffaqiyatli refreshdan keyin so'rovni qayta yuborish
  /// uchun.
  final Dio dio;

  /// Refresh ham muvaffaqiyatsiz bo'lsa chaqiriladi (login ekraniga qaytish).
  final void Function() onSessionExpired;

  Future<bool>? _refreshing;

  static const _retriedKey = '_auth_retried';
  static const skipAuthKey = 'skip_auth';

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra[skipAuthKey] != true) {
      final tokens = await storage.read();
      if (tokens != null) {
        options.headers['Authorization'] = 'Bearer ${tokens.access}';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final isUnauthorized = err.response?.statusCode == 401;
    final canRetry = options.extra[skipAuthKey] != true &&
        options.extra[_retriedKey] != true;

    if (!isUnauthorized || !canRetry) {
      handler.next(err);
      return;
    }

    // So'rov eski token bilan ketgan, token esa allaqachon yangilangan
    // bo'lsa (boshqa so'rov refresh qilgan) — refreshsiz qayta yuboramiz.
    final sentAuth = options.headers['Authorization'];
    final current = await storage.read();
    final alreadyRefreshed = current != null &&
        sentAuth is String &&
        sentAuth != 'Bearer ${current.access}';

    final refreshed = alreadyRefreshed ||
        await (_refreshing ??= _refresh().whenComplete(() {
          _refreshing = null;
        }));

    if (!refreshed) {
      handler.next(err);
      return;
    }

    try {
      final tokens = await storage.read();
      options.extra[_retriedKey] = true;
      if (tokens != null) {
        options.headers['Authorization'] = 'Bearer ${tokens.access}';
      }
      final response = await dio.fetch<Object?>(options);
      handler.resolve(response);
    } on DioException catch (e) {
      handler.next(e);
    }
  }

  Future<bool> _refresh() async {
    final tokens = await storage.read();
    if (tokens == null) {
      onSessionExpired();
      return false;
    }
    try {
      final response = await dio.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refresh': tokens.refresh},
        options: Options(extra: {skipAuthKey: true}),
      );
      final data = response.data;
      final access = data?['access'] as String?;
      final refresh = data?['refresh'] as String? ?? tokens.refresh;
      if (access == null) throw StateError('access_token yo\'q');
      await storage.write(AuthTokens(access: access, refresh: refresh));
      return true;
    } on Object {
      await storage.clear();
      onSessionExpired();
      return false;
    }
  }
}
