// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatsOverview _$StatsOverviewFromJson(Map<String, dynamic> json) =>
    _StatsOverview(
      producedQty: jInt(_fromTotals(json, 'produced_qty')),
      soldQty: jInt(_fromTotals(json, 'sold_qty')),
      soldUzs: jDouble(_fromTotals(json, 'revenue_uzs')),
      materialUzs: jDouble(_fromTotals(json, 'raw_purchase_uzs')),
      expenseUzs: jDouble(_fromTotals(json, 'expenses_uzs')),
      payrollUzs: jDouble(_fromTotals(json, 'wages_uzs')),
      profitUzs: jDouble(_fromTotals(json, 'simple_profit_uzs')),
      netProfitUzs: _fromTotals(json, 'net_profit_uzs') == null
          ? 0
          : jDouble(_fromTotals(json, 'net_profit_uzs')),
      costOfGoodsUzs: _fromTotals(json, 'cost_of_goods_uzs') == null
          ? 0
          : jDouble(_fromTotals(json, 'cost_of_goods_uzs')),
    );

_WorkerRank _$WorkerRankFromJson(Map<String, dynamic> json) => _WorkerRank(
  name: jString(json['full_name']),
  position: jPosition(json['position']),
  qty: jInt(json['qty']),
  earned: jDouble(json['earned_uzs']),
  advance: jDouble(json['advances_uzs']),
  branchId: jIntN(json['filial_id']),
);

_FinanceMonth _$FinanceMonthFromJson(Map<String, dynamic> json) =>
    _FinanceMonth(
      month: jString(json['month']),
      material: jDouble(json['raw_purchase_uzs']),
      expenses: jDouble(json['expenses_uzs']),
      payroll: jDouble(json['wages_uzs']),
      advance: jDouble(json['advances_uzs']),
      revenue: jDouble(json['revenue_uzs']),
    );
