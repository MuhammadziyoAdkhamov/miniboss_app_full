// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worker_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Worker _$WorkerFromJson(Map<String, dynamic> json) => _Worker(
  id: jInt(json['id']),
  branchId: jInt(json['filial_id']),
  fullName: jString(json['full_name']),
  phone: jStringN(json['phone']),
  position: jPosition(json['position']),
  hiredAt: jDateN(json['hired_at']),
  isActive: jBoolTrue(json['is_active']),
);

_WorkerMonthSummary _$WorkerMonthSummaryFromJson(Map<String, dynamic> json) =>
    _WorkerMonthSummary(
      qty: jInt(json['qty']),
      earned: jDouble(json['earned_uzs']),
      advance: jDouble(json['advances_uzs']),
      balance: jDouble(json['closing_uzs']),
    );
