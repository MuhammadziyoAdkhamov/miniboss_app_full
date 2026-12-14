import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/domain/enums.dart';
import '../../core/network/json.dart';
import '../../core/network/json_keys.dart';

part 'payroll_models.freezed.dart';
part 'payroll_models.g.dart';

/// Oylik jadvalidagi bitta hodim qatori.
@Freezed(toJson: false)
abstract class PayrollRow with _$PayrollRow {
  const factory PayrollRow({
    @JsonKey(name: 'worker_id', fromJson: jInt) required int workerId,
    @JsonKey(name: 'full_name', fromJson: jString) required String fullName,
    @JsonKey(fromJson: jPosition) required Position position,

    /// O'tgan oydan qoldiq.
    @JsonKey(name: 'opening_uzs', fromJson: jDouble) required double carryOver,

    /// Shu oy ishladi.
    @JsonKey(name: 'earned_uzs', fromJson: jDouble) required double earned,
    @JsonKey(name: 'advances_uzs', fromJson: jDouble) required double advance,

    /// Berildi (oylik).
    @JsonKey(name: 'paid_uzs', fromJson: jDouble) required double paid,

    /// Qoldiq = o'tgan oydan + ishladi − avans − berildi. Serverdan keladi.
    @JsonKey(name: 'closing_uzs', fromJson: jDouble) required double balance,
  }) = _PayrollRow;

  factory PayrollRow.fromJson(Map<String, dynamic> json) =>
      _$PayrollRowFromJson(json);
}

/// Hodimning oy ichidagi ish yozuvi.
@Freezed(toJson: false)
abstract class PayrollDetail with _$PayrollDetail {
  const factory PayrollDetail({
    @JsonKey(fromJson: jDate) required DateTime date,
    @JsonKey(name: 'batch_code', fromJson: jString) required String batchCode,
    @JsonKey(name: 'model_name', fromJson: jStringDash)
    required String modelName,
    @JsonKey(fromJson: jStage) required Stage stage,
    @JsonKey(fromJson: jInt) required int qty,
    @JsonKey(name: 'rate_uzs', fromJson: jDouble) required double rate,
    @JsonKey(name: 'amount_uzs', fromJson: jDouble) required double amount,
  }) = _PayrollDetail;

  factory PayrollDetail.fromJson(Map<String, dynamic> json) =>
      _$PayrollDetailFromJson(json);
}

/// Avans yoki oylik to'lovi. Turi JSON da emas — qaysi ro'yxatdan
/// kelganiga qarab beriladi.
@Freezed(fromJson: false, toJson: false)
abstract class Payment with _$Payment {
  const factory Payment({
    required int id,
    required bool isAdvance,
    required double amount,
    required DateTime date,
    required String? note,
  }) = _Payment;

  factory Payment.fromJson(Map<String, dynamic> j, {required bool isAdvance}) =>
      Payment(
        id: asInt(j['id']),
        isAdvance: isAdvance,
        amount: asDouble(j['amount_uzs']),
        date: asDate(j['date']),
        note: asStringOrNull(j['note']),
      );
}

/// Hodimning oy tafsiloti (`GET /payroll/{worker_id}`).
@Freezed(fromJson: false, toJson: false)
abstract class WorkerPayroll with _$WorkerPayroll {
  const factory WorkerPayroll({
    required PayrollRow summary,
    required List<PayrollDetail> works,
    required List<Payment> payments,
  }) = _WorkerPayroll;

  /// Avans va oylik to'lovlari bitta ro'yxatga, yangisi tepada.
  factory WorkerPayroll.fromJson(Map<String, dynamic> j) => WorkerPayroll(
        summary: PayrollRow.fromJson(asMap(j['summary'])),
        works: asList(j['works']).map(PayrollDetail.fromJson).toList(),
        payments: [
          for (final a in asList(j['advances'])) Payment.fromJson(a, isAdvance: true),
          for (final p in asList(j['payments'])) Payment.fromJson(p, isAdvance: false),
        ]..sort((a, b) => b.date.compareTo(a.date)),
      );
}
