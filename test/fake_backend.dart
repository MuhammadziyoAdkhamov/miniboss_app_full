import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Widget testlar uchun soxta backend — javoblar haqiqiy API shaklida
/// (`/api/v1`). Tarmoqqa chiqmaydi.
class FakeBackend implements HttpClientAdapter {
  // Haqiqiy serverdagi parol bilan bir xil bo'lmasin (repo ochiq).
  static const password = 'soxta-parol-1';

  /// Telefonning oxirgi 9 raqami → foydalanuvchi.
  static const users = {
    '900000000': {'id': 1, 'full_name': 'Boshliq', 'role': 'boss', 'filial_id': null},
    '900000001': {'id': 2, 'full_name': 'Bosh manager', 'role': 'head_manager', 'filial_id': 1},
    '900000002': {'id': 3, 'full_name': 'Yordamchi', 'role': 'assistant_manager', 'filial_id': 2},
    '900000003': {'id': 4, 'full_name': 'Omborchi', 'role': 'storekeeper', 'filial_id': 1},
    '900000004': {'id': 5, 'full_name': 'Sotuvchi', 'role': 'seller', 'filial_id': null},
  };

  final _tokens = <String, Map<String, Object?>>{};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path.replaceFirst('/api/v1', '');
    final (status, body) = _handle(options.method, path, options);
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  (int, Object?) _handle(String method, String path, RequestOptions o) {
    if (method == 'POST' && path == '/auth/login') {
      final data = o.data is Map ? o.data as Map : const {};
      final digits = '${data['phone']}'.replaceAll(RegExp(r'\D'), '');
      final key = digits.length >= 9 ? digits.substring(digits.length - 9) : digits;
      final user = users[key];
      if (user == null || data['password'] != password) {
        return (401, _error('UNAUTHORIZED', "Telefon raqami yoki parol noto'g'ri"));
      }
      final token = 'token-$key';
      _tokens[token] = user;
      return (200, {'access': token, 'refresh': 'refresh-$key-0000', 'expires_in': 900, 'user': user});
    }
    final auth = '${o.headers['Authorization']}';
    final user = _tokens[auth.replaceFirst('Bearer ', '')];
    if (user == null) return (401, _error('UNAUTHORIZED', 'Avtorizatsiya kerak'));

    if (path == '/me') return (200, {...user, 'phone': '+998', 'is_active': true});
    if (path == '/filials') {
      return (200, [
        {'id': 1, 'name': '1-filial', 'is_main': true},
        {'id': 2, 'name': '2-filial', 'is_main': false},
        {'id': 3, 'name': '3-filial', 'is_main': false},
      ]);
    }
    if (path == '/raw-materials') {
      return (200, {
        'items': [
          {
            'id': 7,
            'filial_id': user['filial_id'] ?? 1,
            'name': 'Interlok',
            'color': 'qora',
            'weight_kg': '120.000',
            'remaining_kg': '12.500',
            'price_per_kg': '3.20',
            'currency': 'USD',
            'rate': '12198.58',
            'total_uzs': 4684255,
            'date': '2026-12-01',
            'note': null,
          },
        ],
        'total': 1,
      });
    }
    if (path == '/stock' || path == '/seller/stock') return (200, <Object?>[]);
    if (path == '/payroll') return (200, {'month': '2026-12', 'rows': <Object?>[]});
    return (200, {'items': <Object?>[], 'total': 0});
  }

  Map<String, Object?> _error(String code, String message) => {
        'error': {'code': code, 'message': message, 'details': null},
      };

  @override
  void close({bool force = false}) {}
}
