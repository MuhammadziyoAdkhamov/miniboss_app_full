import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/enums.dart';
import '../../core/network/api_client.dart';
import '../../core/network/json.dart';
import '../../core/network/providers.dart';
import 'worker_models.dart';

enum WorkerStatus { active, dismissed }

class WorkersRepository {
  WorkersRepository(this._api);

  final ApiClient _api;

  Future<PageResult<Worker>> list({
    required int page,
    int? branchId,
    Position? position,
    WorkerStatus? status,
    String? query,
    int limit = ApiClient.pageSize,
  }) {
    return _api.getPage(
      '/workers',
      page: page,
      limit: limit,
      fromJson: Worker.fromJson,
      query: {
        'filial_id': branchId,
        'position': position?.wire,
        'is_active': status == null ? null : status == WorkerStatus.active,
        'q': query,
      },
    );
  }

  /// Shu lavozimdagi faol hodimlar ("Bajarildi" oynasi uchun).
  Future<List<Worker>> activeByPosition(int branchId, Position position) async {
    final page = await list(
      page: 1,
      branchId: branchId,
      position: position,
      status: WorkerStatus.active,
      limit: 200,
    );
    return page.items;
  }

  /// Filialning barcha faol hodimlari (avans/oylik formasi uchun).
  Future<List<Worker>> allActive(int? branchId) async {
    final page = await list(
      page: 1,
      branchId: branchId,
      status: WorkerStatus.active,
      limit: 200,
    );
    return page.items;
  }

  Future<void> create(WorkerInput input, {required String key}) =>
      _api.post('/workers', data: input.toJson(), idempotencyKey: key);

  Future<void> update(int id, WorkerInput input, {required String key}) =>
      _api.patch('/workers/$id', data: input.toJson(), idempotencyKey: key);

  /// Ishdan bo'shatish (`is_active = false`, sana — bugun).
  Future<void> dismiss(int id) =>
      _api.patch('/workers/$id', data: {'is_active': false});

  Future<WorkerMonthSummary> summary(int id, DateTime month) async {
    final json = await _api.get(
      '/payroll/$id',
      query: {'month': monthKey(month)},
    );
    return WorkerMonthSummary.fromJson(asMap(json['summary']));
  }
}

final workersRepositoryProvider = Provider<WorkersRepository>(
  (ref) => WorkersRepository(ref.watch(apiClientProvider)),
);
