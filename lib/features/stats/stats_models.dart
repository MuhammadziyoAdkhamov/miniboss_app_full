import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/domain/enums.dart';
import '../../core/network/json.dart';
import '../../core/network/json_keys.dart';

part 'stats_models.freezed.dart';
part 'stats_models.g.dart';

/// Birinchi mavjud kalit qiymati (statistika javoblarida nomlar turlicha).
Object? _pick(Map<String, dynamic> j, List<String> keys) {
  for (final k in keys) {
    if (j[k] != null) return j[k];
  }
  return null;
}

const _nameKeys = ['model_name', 'client_name', 'full_name', 'name', 'filial_name'];
const _qtyKeys = ['qty', 'produced_qty', 'produced', 'done', 'remaining_kg'];
const _amountKeys = [
  'amount_uzs',
  'revenue_uzs',
  'total_uzs',
  'value_uzs',
  'remaining_uzs',
  'finished_value_uzs',
];
const _dateKeys = ['date', 'day'];

/// Kun yoki oy bo'yicha nuqta (grafik uchun).
@Freezed(fromJson: false, toJson: false)
abstract class SeriesPoint with _$SeriesPoint {
  const factory SeriesPoint({
    /// `2026-12-14` yoki `2026-12`.
    required String label,
    required double value,

    /// Ikkinchi qiymat (masalan, sotuvda so'm).
    @Default(0) double value2,
  }) = _SeriesPoint;
}

/// Nom → son/summa qatori (jadval uchun).
///
/// `fromJson` qo'lda: kalit nomlari javobga qarab turlicha ([_pick]).
@Freezed(fromJson: false, toJson: false)
abstract class NamedValue with _$NamedValue {
  const factory NamedValue({
    required String name,
    required double qty,
    @Default(0) double amount,
    String? extra,
  }) = _NamedValue;

  factory NamedValue.fromJson(Map<String, dynamic> j) => NamedValue(
        name: asString(_pick(j, _nameKeys), fallback: '—'),
        qty: asDouble(_pick(j, _qtyKeys)),
        amount: asDouble(_pick(j, _amountKeys)),
        extra: asStringOrNull(j['filial_name']) == asStringOrNull(_pick(j, _nameKeys))
            ? null
            : asStringOrNull(j['filial_name']),
      );
}

/// Qiymatlar `totals` ichida keladi.
Object? _fromTotals(Map<dynamic, dynamic> json, String key) =>
    asMap(json['totals'])[key];

/// `GET /stats/overview` → `totals`.
@Freezed(toJson: false)
abstract class StatsOverview with _$StatsOverview {
  const factory StatsOverview({
    @JsonKey(name: 'produced_qty', readValue: _fromTotals, fromJson: jInt)
    required int producedQty,
    @JsonKey(name: 'sold_qty', readValue: _fromTotals, fromJson: jInt)
    required int soldQty,
    @JsonKey(name: 'revenue_uzs', readValue: _fromTotals, fromJson: jDouble)
    required double soldUzs,
    @JsonKey(name: 'raw_purchase_uzs', readValue: _fromTotals, fromJson: jDouble)
    required double materialUzs,
    @JsonKey(name: 'expenses_uzs', readValue: _fromTotals, fromJson: jDouble)
    required double expenseUzs,
    @JsonKey(name: 'wages_uzs', readValue: _fromTotals, fromJson: jDouble)
    required double payrollUzs,

    /// Sodda foyda = tushum − xomashyo − xarajat − ish haqi. Server hisoblaydi.
    @JsonKey(name: 'simple_profit_uzs', readValue: _fromTotals, fromJson: jDouble)
    required double profitUzs,

    /// Sof foyda = tushum − sotilgan mahsulot tannarxi.
    @JsonKey(name: 'net_profit_uzs', readValue: _fromTotals, fromJson: jDouble)
    @Default(0)
    double netProfitUzs,

    /// Sotilgan mahsulot tannarxi.
    @JsonKey(name: 'cost_of_goods_uzs', readValue: _fromTotals, fromJson: jDouble)
    @Default(0)
    double costOfGoodsUzs,
  }) = _StatsOverview;

  factory StatsOverview.fromJson(Map<String, dynamic> json) =>
      _$StatsOverviewFromJson(json);
}

@Freezed(fromJson: false, toJson: false)
abstract class StatsProduction with _$StatsProduction {
  const factory StatsProduction({
    required List<SeriesPoint> daily,
    required Map<Stage, int> waiting,
    required List<NamedValue> byModel,
    required Map<Stage, int> defects,
  }) = _StatsProduction;

  factory StatsProduction.fromJson(Map<String, dynamic> j) {
    final waiting = asMap(j['waiting_by_stage']);
    return StatsProduction(
      daily: [
        for (final e in asList(j['by_day']))
          SeriesPoint(
            label: asString(_pick(e, _dateKeys)),
            value: asDouble(_pick(e, _qtyKeys)),
          ),
      ]..sort((a, b) => a.label.compareTo(b.label)),
      waiting: {
        for (final e in waiting.entries) Stage.fromWire(e.key): asInt(e.value),
      },
      byModel: asList(j['by_model']).map(NamedValue.fromJson).toList(),
      defects: {
        for (final e in asList(j['by_stage']))
          if (asInt(e['brak']) > 0) Stage.fromWire(asString(e['stage'])): asInt(e['brak']),
      },
    );
  }
}

@Freezed(toJson: false)
abstract class WorkerRank with _$WorkerRank {
  const factory WorkerRank({
    @JsonKey(name: 'full_name', fromJson: jString) required String name,
    @JsonKey(fromJson: jPosition) required Position position,
    @JsonKey(fromJson: jInt) required int qty,
    @JsonKey(name: 'earned_uzs', fromJson: jDouble) required double earned,
    @JsonKey(name: 'advances_uzs', fromJson: jDouble) required double advance,
    @JsonKey(name: 'filial_id', fromJson: jIntN) int? branchId,
  }) = _WorkerRank;

  factory WorkerRank.fromJson(Map<String, dynamic> json) =>
      _$WorkerRankFromJson(json);
}

@Freezed(fromJson: false, toJson: false)
abstract class StatsWorkers with _$StatsWorkers {
  const factory StatsWorkers({
    required List<NamedValue> byBranch,
    required Map<Position, int> byPosition,
    required List<WorkerRank> ranking,
    required List<WorkerRank> idle,
  }) = _StatsWorkers;

  /// Filial va lavozim bo'yicha sonlar reyting ro'yxatidan (u barcha faol
  /// hodimlarni o'z ichiga oladi) hisoblanadi.
  factory StatsWorkers.fromJson(
    Map<String, dynamic> j, {
    required String Function(int? branchId) branchName,
  }) {
    final ranking = asList(j['ranking']).map(WorkerRank.fromJson).toList();
    final idle = asList(j['idle_active_workers']).map(WorkerRank.fromJson).toList();
    final all = {for (final r in [...ranking, ...idle]) '${r.name}|${r.branchId}': r}.values;
    final byBranch = <int?, int>{};
    final byPosition = <Position, int>{};
    for (final r in all) {
      byBranch.update(r.branchId, (v) => v + 1, ifAbsent: () => 1);
      byPosition.update(r.position, (v) => v + 1, ifAbsent: () => 1);
    }
    final branchIds = byBranch.keys.toList()..sort((a, b) => (a ?? 0).compareTo(b ?? 0));
    return StatsWorkers(
      byBranch: [
        for (final b in branchIds)
          NamedValue(name: branchName(b), qty: byBranch[b]!.toDouble()),
      ],
      byPosition: byPosition,
      ranking: ranking.where((r) => r.qty > 0 || r.earned > 0).toList(),
      idle: idle,
    );
  }
}

@Freezed(fromJson: false, toJson: false)
abstract class StatsStock with _$StatsStock {
  const factory StatsStock({
    /// Filial bo'yicha: name = filial, qty = kg (`remaining_kg` — satr
    /// bo'lib keladi), amount = so'm (`remaining_uzs`).
    required List<NamedValue> materials,

    /// name = model, extra = filial, qty = dona.
    required List<NamedValue> finished,

    /// name = model, extra = sotuvchi, qty = dona.
    required List<NamedValue> seller,
  }) = _StatsStock;

  factory StatsStock.fromJson(Map<String, dynamic> j) => StatsStock(
        materials: asList(j['raw_materials']).map(NamedValue.fromJson).toList(),
        finished: asList(j['finished']).map(NamedValue.fromJson).toList(),
        seller: const [],
      );
}

@Freezed(fromJson: false, toJson: false)
abstract class StatsSales with _$StatsSales {
  const factory StatsSales({
    /// value = dona, value2 = so'm.
    required List<SeriesPoint> daily,
    required List<NamedValue> byModel,
    required List<NamedValue> byCustomer,
  }) = _StatsSales;

  factory StatsSales.fromJson(Map<String, dynamic> j) => StatsSales(
        daily: [
          for (final e in asList(j['by_day']))
            SeriesPoint(
              label: asString(_pick(e, _dateKeys)),
              value: asDouble(_pick(e, _qtyKeys)),
              value2: asDouble(_pick(e, _amountKeys)),
            ),
        ]..sort((a, b) => a.label.compareTo(b.label)),
        byModel: asList(j['by_model']).map(NamedValue.fromJson).toList(),
        byCustomer: asList(j['by_client']).map(NamedValue.fromJson).toList(),
      );
}

@Freezed(toJson: false)
abstract class FinanceMonth with _$FinanceMonth {
  const FinanceMonth._();

  const factory FinanceMonth({
    @JsonKey(fromJson: jString) required String month,
    @JsonKey(name: 'raw_purchase_uzs', fromJson: jDouble) required double material,
    @JsonKey(name: 'expenses_uzs', fromJson: jDouble) required double expenses,
    @JsonKey(name: 'wages_uzs', fromJson: jDouble) required double payroll,
    @JsonKey(name: 'advances_uzs', fromJson: jDouble) required double advance,
    @JsonKey(name: 'revenue_uzs', fromJson: jDouble) required double revenue,
  }) = _FinanceMonth;

  factory FinanceMonth.fromJson(Map<String, dynamic> json) =>
      _$FinanceMonthFromJson(json);

  FinanceMonth operator +(FinanceMonth o) => FinanceMonth(
        month: month,
        material: material + o.material,
        expenses: expenses + o.expenses,
        payroll: payroll + o.payroll,
        advance: advance + o.advance,
        revenue: revenue + o.revenue,
      );
}

/// Sof foyda jadvalidagi qator: model, filial yoki kun.
///
/// `by_model` / `by_filial` / `by_day` elementlari jonli tekshirilmagan —
/// kalitlar [_pick] bilan taxminiy o'qiladi.
@Freezed(fromJson: false, toJson: false)
abstract class ProfitRow with _$ProfitRow {
  const factory ProfitRow({
    /// Model nomi, filial nomi yoki sana (`2026-12-14`).
    required String name,
    required double qty,
    required double revenue,
    required double cost,
    required double profit,
  }) = _ProfitRow;

  factory ProfitRow.fromJson(Map<String, dynamic> j) {
    final filialId = asIntOrNull(j['filial_id']);
    final name = asStringOrNull(_pick(j, [..._nameKeys, ..._dateKeys])) ??
        (filialId == null ? '—' : '$filialId-filial');
    final revenue = asDouble(_pick(j, ['revenue_uzs', 'amount_uzs', 'total_uzs']));
    final cost = asDouble(_pick(j, ['cost_uzs', 'cost_of_goods_uzs']));
    final profit = _pick(j, ['profit_uzs', 'net_profit_uzs']);
    return ProfitRow(
      name: name,
      qty: asDouble(_pick(j, _qtyKeys)),
      revenue: revenue,
      cost: cost,
      // Foyda kelmasa — tushum − tannarx.
      profit: profit == null ? revenue - cost : asDouble(profit),
    );
  }
}

/// `GET /stats/profit` — sof foyda (sotuv − tannarx). Faqat boshliq.
@Freezed(fromJson: false, toJson: false)
abstract class StatsProfit with _$StatsProfit {
  const factory StatsProfit({
    required int qty,
    required double revenue,
    required double cost,
    required double profit,

    /// Foyda / tushum, foizda.
    required double marginPercent,
    required List<ProfitRow> byModel,
    required List<ProfitRow> byBranch,

    /// Kun bo'yicha, eski → yangi.
    required List<ProfitRow> byDay,
  }) = _StatsProfit;

  factory StatsProfit.fromJson(Map<String, dynamic> j) {
    final t = asMap(j['totals']);
    List<ProfitRow> rows(String key) => asList(j[key]).map(ProfitRow.fromJson).toList();
    return StatsProfit(
      qty: asInt(t['qty']),
      revenue: asDouble(t['revenue_uzs']),
      cost: asDouble(t['cost_uzs']),
      profit: asDouble(t['profit_uzs']),
      marginPercent: asDouble(t['margin_percent']),
      byModel: rows('by_model'),
      byBranch: rows('by_filial'),
      byDay: rows('by_day')..sort((a, b) => a.name.compareTo(b.name)),
    );
  }
}

@Freezed(fromJson: false, toJson: false)
abstract class StatsFinance with _$StatsFinance {
  const factory StatsFinance({
    required List<FinanceMonth> months,
    required List<NamedValue> expensesByName,
  }) = _StatsFinance;

  /// `by_filial_month` oylar bo'yicha jamlanadi.
  factory StatsFinance.fromJson(Map<String, dynamic> j) {
    final byMonth = <String, FinanceMonth>{};
    for (final e in asList(j['by_filial_month']).map(FinanceMonth.fromJson)) {
      byMonth.update(e.month, (v) => v + e, ifAbsent: () => e);
    }
    final months = byMonth.keys.toList()..sort();
    return StatsFinance(
      months: [for (final m in months) byMonth[m]!],
      expensesByName: asList(j['expenses_by_name']).map(NamedValue.fromJson).toList(),
    );
  }
}
