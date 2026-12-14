import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/auth_controller.dart';
import '../auth/token_storage.dart';
import '../config/env.dart';
import 'api_client.dart';
import 'auth_interceptor.dart';

/// Tokenlar saqlanadigan joy. Testda `MemoryTokenStorage` bilan almashtiriladi.
final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => SecureTokenStorage(),
);

/// Internet holati: `true` — bor. Tarmoq xatosi kelsa `false` bo'ladi,
/// keyingi muvaffaqiyatli javobda yana `true`.
class NetworkStatus extends Notifier<bool> {
  @override
  bool build() => true;

  void report(bool online) {
    if (state != online) state = online;
  }
}

final networkStatusProvider =
    NotifierProvider<NetworkStatus, bool>(NetworkStatus.new);

/// Testlarda soxta backend ulash uchun. Ilovada `null` — haqiqiy tarmoq.
final httpAdapterProvider = Provider<HttpClientAdapter?>((ref) => null);

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Env.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
    ),
  );
  final adapter = ref.watch(httpAdapterProvider);
  if (adapter != null) dio.httpClientAdapter = adapter;
  dio.interceptors.add(
    AuthInterceptor(
      storage: ref.watch(tokenStorageProvider),
      dio: dio,
      onSessionExpired: () =>
          ref.read(authControllerProvider.notifier).onSessionExpired(),
    ),
  );
  ref.onDispose(dio.close);
  return dio;
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(
    ref.watch(dioProvider),
    onNetworkResult: (online) =>
        ref.read(networkStatusProvider.notifier).report(online),
  );
});
