// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payroll_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PayrollRow _$PayrollRowFromJson(Map<String, dynamic> json) => _PayrollRow(
  workerId: jInt(json['worker_id']),
  fullName: jString(json['full_name']),
  position: jPosition(json['position']),
  carryOver: jDouble(json['opening_uzs']),
  earned: jDouble(json['earned_uzs']),
  advance: jDouble(json['advances_uzs']),
  paid: jDouble(json['paid_uzs']),
  balance: jDouble(json['closing_uzs']),
);

_PayrollDetail _$PayrollDetailFromJson(Map<String, dynamic> json) =>
    _PayrollDetail(
      date: jDate(json['date']),
      batchCode: jString(json['batch_code']),
      modelName: jStringDash(json['model_name']),
      stage: jStage(json['stage']),
      qty: jInt(json['qty']),
      rate: jDouble(json['rate_uzs']),
      amount: jDouble(json['amount_uzs']),
    );
