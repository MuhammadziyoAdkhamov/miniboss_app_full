import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/api_client.dart';
import '../../core/network/json.dart';
import '../../core/network/providers.dart';
import '../production/production_models.dart';
import 'stats_models.dart';

/// Statistika davri.
enum StatsPeriod { today, week, month, range }

/// Davr + filial filtri.
class StatsFilter {
  const StatsFilter({
    required this.period,
    required this.from,
    required this.to,
    required this.branchId,
  });

  final StatsPeriod period;
  final DateTime from;
  final DateTime to;
  final int? branchId;

  /// Tanlangan davr uchun boshlanish/tugash sanalarini hisoblaydi.
  factory StatsFilter.of(
    StatsPeriod period, {
    required DateTime today,
    int? branchId,
    DateTime? from,
    DateTime? to,
  }) {
    final day = DateTime(today.year, today.month, today.day);
    return switch (period) {
      StatsPeriod.today =>
        StatsFilter(period: period, from: day, to: day, branchId: branchId),
      StatsPeriod.week => StatsFilter(
          period: period,
          from: day.subtract(const Duration(days: 6)),
          to: day,
          branchId: branchId,
        ),
      StatsPeriod.month => StatsFilter(
          period: period,
          from: DateTime(day.year, day.month),
          to: day,
          branchId: branchId,
        ),
      StatsPeriod.range => StatsFilter(
          period: period,
          from: from ?? day.subtract(const Duration(days: 29)),
          to: to ?? day,
          branchId: branchId,
        ),
    };
  }

  Map<String, Object?> get query => {
        'from': dateOnly(from),
        'to': dateOnly(to),
        'filial_id': branchId,
      };

  @override
  bool operator ==(Object other) =>
      other is StatsFilter &&
      other.period == period &&
      other.from == from &&
      other.to == to &&
      other.branchId == branchId;

  @override
  int get hashCode => Object.hash(period, from, to, branchId);
}

class StatsRepository {
  StatsRepository(this._api);

  final ApiClient _api;

  Future<StatsOverview> overview(StatsFilter f) async =>
      StatsOverview.fromJson(await _api.get('/stats/overview', query: f.query));

  Future<StatsProduction> production(StatsFilter f) async =>
      StatsProduction.fromJson(await _api.get('/stats/production', query: f.query));

  Future<StatsWorkers> workers(StatsFilter f) async => StatsWorkers.fromJson(
        await _api.get('/stats/workers', query: f.query),
        branchName: (id) => id == null ? '—' : '$id-filial',
      );

  Future<StatsStock> stock(StatsFilter f) async =>
      StatsStock.fromJson(await _api.get('/stats/stock', query: f.query));

  Future<StatsSales> sales(StatsFilter f) async =>
      StatsSales.fromJson(await _api.get('/stats/sales', query: f.query));

  Future<StatsFinance> finance(StatsFilter f) async =>
      StatsFinance.fromJson(await _api.get('/stats/finance', query: f.query));

  /// Sof foyda (sotuv − tannarx). Faqat boshliq.
  Future<StatsProfit> profit(StatsFilter f) async =>
      StatsProfit.fromJson(await _api.get('/stats/profit', query: f.query));

  /// Partiyalar tannarxi. Davrga bog'liq emas — hozirgi holat.
  /// [inStock] — faqat omborda mahsuloti borlar.
  Future<List<BatchCostRow>> batchCosts(BatchCostsFilter f) async {
    final list = await _api.getList(
      '/stats/batch-costs',
      query: {'filial_id': f.branchId, 'in_stock': f.inStock ? true : null},
    );
    return list.map(BatchCostRow.fromJson).toList();
  }
}

/// "Tannarx" bo'limi filtri.
class BatchCostsFilter {
  const BatchCostsFilter({required this.branchId, required this.inStock});

  final int? branchId;
  final bool inStock;

  @override
  bool operator ==(Object other) =>
      other is BatchCostsFilter &&
      other.branchId == branchId &&
      other.inStock == inStock;

  @override
  int get hashCode => Object.hash(branchId, inStock);
}

final statsRepositoryProvider = Provider<StatsRepository>(
  (ref) => StatsRepository(ref.watch(apiClientProvider)),
);

final statsOverviewProvider = FutureProvider.autoDispose
    .family<StatsOverview, StatsFilter>(
        (ref, f) => ref.watch(statsRepositoryProvider).overview(f));
final statsProductionProvider = FutureProvider.autoDispose
    .family<StatsProduction, StatsFilter>(
        (ref, f) => ref.watch(statsRepositoryProvider).production(f));
final statsWorkersProvider = FutureProvider.autoDispose
    .family<StatsWorkers, StatsFilter>(
        (ref, f) => ref.watch(statsRepositoryProvider).workers(f));
final statsStockProvider = FutureProvider.autoDispose
    .family<StatsStock, StatsFilter>(
        (ref, f) => ref.watch(statsRepositoryProvider).stock(f));
final statsSalesProvider = FutureProvider.autoDispose
    .family<StatsSales, StatsFilter>(
        (ref, f) => ref.watch(statsRepositoryProvider).sales(f));
final statsFinanceProvider = FutureProvider.autoDispose
    .family<StatsFinance, StatsFilter>(
        (ref, f) => ref.watch(statsRepositoryProvider).finance(f));
final statsProfitProvider = FutureProvider.autoDispose
    .family<StatsProfit, StatsFilter>(
        (ref, f) => ref.watch(statsRepositoryProvider).profit(f));
final batchCostsProvider = FutureProvider.autoDispose
    .family<List<BatchCostRow>, BatchCostsFilter>(
        (ref, f) => ref.watch(statsRepositoryProvider).batchCosts(f));
