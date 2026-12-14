// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'production_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BatchStage _$BatchStageFromJson(Map<String, dynamic> json) => _BatchStage(
  stage: jStage(json['stage']),
  enabled: jBoolTrue(json['enabled']),
  done: jInt(json['done']),
  waiting: jInt(json['waiting']),
  defect: jInt(json['brak']),
);

_StageCost _$StageCostFromJson(Map<String, dynamic> json) => _StageCost(
  stage: jStage(json['stage']),
  qty: jInt(json['qty']),
  amount: jDouble(json['amount_uzs']),
  unit: jDouble(json['unit_uzs']),
);

_BatchCost _$BatchCostFromJson(Map<String, dynamic> json) => _BatchCost(
  materialTotal: jDouble(json['material_uzs']),
  cutQty: jInt(json['cut_qty']),
  materialUnit: jDouble(json['material_unit_uzs']),
  stages: _readStageCosts(json['stages']),
  wagesUnit: jDouble(json['wages_unit_uzs']),
  productionUnit: jDouble(json['production_unit_uzs']),
  overheadUnit: jDouble(json['overhead_unit_uzs']),
  unitCost: jDouble(json['unit_cost_uzs']),
  producedQty: jInt(json['produced_qty']),
  soldQty: jInt(json['sold_qty']),
  availableQty: jInt(json['available_qty']),
);
