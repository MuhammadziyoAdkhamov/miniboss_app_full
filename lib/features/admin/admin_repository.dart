import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/api_client.dart';
import '../../core/network/json.dart';
import '../../core/network/providers.dart';
import 'admin_models.dart';

/// Foydalanuvchilar va faoliyat lentasi.
class AdminRepository {
  AdminRepository(this._api);

  final ApiClient _api;

  Future<PageResult<AppUser>> users({required int page, int limit = 50}) =>
      _api.getPage('/users', page: page, limit: limit, fromJson: AppUser.fromJson);

  Future<void> createUser(AppUserInput input, {required String key}) =>
      _api.post('/users', data: input.toJson(), idempotencyKey: key);

  Future<void> updateUser(int id, AppUserInput input, {required String key}) =>
      _api.patch('/users/$id', data: input.toJson(), idempotencyKey: key);

  /// Bloklash — `is_active = false`.
  Future<void> setBlocked(int id, {required bool blocked}) =>
      _api.patch('/users/$id', data: {'is_active': !blocked});

  Future<void> resetPassword(int id, String password, {required String key}) =>
      _api.post(
        '/users/$id/reset-password',
        data: {'password': password},
        idempotencyKey: key,
      );

  Future<PageResult<ActivityEntry>> activity({
    required int page,
    int? userId,
    int? branchId,
    DateTime? from,
    DateTime? to,
  }) =>
      _api.getPage(
        '/activity',
        page: page,
        fromJson: ActivityEntry.fromJson,
        query: {
          'user_id': userId,
          'filial_id': branchId,
          'from': from == null ? null : dateOnly(from),
          'to': to == null ? null : dateOnly(to),
        },
      );
}

final adminRepositoryProvider = Provider<AdminRepository>(
  (ref) => AdminRepository(ref.watch(apiClientProvider)),
);
