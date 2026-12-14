import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/api_client.dart';
import '../../core/network/json.dart';
import '../../core/network/providers.dart';
import 'warehouse_models.dart';

/// Xomashyo, xarajat, valyuta kursi va tayyor mahsulot ombori.
class WarehouseRepository {
  WarehouseRepository(this._api);

  final ApiClient _api;

  // ── Xomashyo ──────────────────────────────────────────────────────────
  Future<PageResult<RawMaterial>> materials({
    required int page,
    int? branchId,
    bool onlyWithStock = false,
    DateTime? from,
    DateTime? to,
    String? query,
    int limit = ApiClient.pageSize,
  }) {
    return _api.getPage(
      '/raw-materials',
      page: page,
      limit: limit,
      fromJson: RawMaterial.fromJson,
      query: {
        'filial_id': branchId,
        'in_stock': onlyWithStock ? true : null,
        'from': from == null ? null : dateOnly(from),
        'to': to == null ? null : dateOnly(to),
        'q': query,
      },
    );
  }

  /// Qoldig'i bor lotlar (partiya ochish uchun).
  Future<List<RawMaterial>> materialsWithStock(int branchId) async {
    final page = await materials(
      page: 1,
      branchId: branchId,
      onlyWithStock: true,
      limit: 200,
    );
    return page.items;
  }

  /// Filialdagi xomashyo qoldig'i (kg).
  Future<double> materialRemainingKg(int? branchId) async {
    final items = await _api.getAll(
      '/raw-materials',
      query: {'filial_id': branchId, 'in_stock': true},
    );
    return items.fold<double>(0, (a, e) => a + asDouble(e['remaining_kg']));
  }

  Future<void> createMaterial(RawMaterialInput input, {required String key}) =>
      _api.post('/raw-materials', data: input.toJson(), idempotencyKey: key);

  Future<void> updateMaterial(
    int id,
    RawMaterialInput input, {
    required String key,
  }) =>
      _api.patch('/raw-materials/$id', data: input.toJson(), idempotencyKey: key);

  Future<void> deleteMaterial(int id) => _api.delete('/raw-materials/$id');

  // ── Valyuta ───────────────────────────────────────────────────────────
  Future<CurrencyRate> rate(DateTime date) async {
    final json = await _api.get(
      '/currency-rates',
      query: {'date': dateOnly(date)},
    );
    return CurrencyRate.fromJson(json);
  }

  // ── Xarajatlar ────────────────────────────────────────────────────────
  Future<PageResult<Expense>> expenses({required int page, int? branchId}) {
    return _api.getPage(
      '/expenses',
      page: page,
      fromJson: Expense.fromJson,
      query: {'filial_id': branchId},
    );
  }

  /// Bir oy xarajatlari jami (so'm).
  Future<double> monthExpenseTotal({int? branchId, required DateTime month}) async {
    final from = DateTime(month.year, month.month);
    final to = DateTime(month.year, month.month + 1, 0);
    final items = await _api.getAll(
      '/expenses',
      query: {
        'filial_id': branchId,
        'from': dateOnly(from),
        'to': dateOnly(to),
      },
    );
    return items.fold<double>(0, (a, e) => a + asDouble(e['amount_uzs']));
  }

  Future<void> createExpense(ExpenseInput input, {required String key}) =>
      _api.post('/expenses', data: input.toJson(), idempotencyKey: key);

  Future<void> updateExpense(int id, ExpenseInput input, {required String key}) =>
      _api.patch('/expenses/$id', data: input.toJson(), idempotencyKey: key);

  Future<void> deleteExpense(int id) => _api.delete('/expenses/$id');

  // ── Tayyor mahsulot ───────────────────────────────────────────────────

  /// Filial omboridagi qoldiq. Filial tanlanmasa — barcha filiallar
  /// model bo'yicha jamlanadi.
  Future<List<FinishedStock>> finishedStock({int? branchId}) async {
    final rows = await _api.getList('/stock', query: {'filial_id': branchId});
    final byModel = <int, FinishedStock>{};
    for (final r in rows) {
      final s = FinishedStock.fromJson(r);
      final old = byModel[s.modelId];
      byModel[s.modelId] = old == null
          ? s
          : FinishedStock(
              modelId: s.modelId,
              modelName: s.modelName,
              imageUrl: s.imageUrl ?? old.imageUrl,
              qty: old.qty + s.qty,
            );
    }
    return byModel.values.where((e) => e.qty > 0).toList()
      ..sort((a, b) => a.modelName.compareTo(b.modelName));
  }

  Future<PageResult<StockMovement>> movements({
    required int modelId,
    required int page,
    int? branchId,
  }) {
    return _api.getPage(
      '/stock/moves',
      page: page,
      fromJson: StockMovement.fromJson,
      query: {'model_id': modelId, 'filial_id': branchId},
    );
  }
}

final warehouseRepositoryProvider = Provider<WarehouseRepository>(
  (ref) => WarehouseRepository(ref.watch(apiClientProvider)),
);
