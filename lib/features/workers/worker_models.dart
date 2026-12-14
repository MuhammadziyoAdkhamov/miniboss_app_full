import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/domain/enums.dart';
import '../../core/network/json.dart';
import '../../core/network/json_keys.dart';

part 'worker_models.freezed.dart';
part 'worker_models.g.dart';

/// Hodim (bichuvchi, tikuvchi...). Ilovaga kirmaydi.
@Freezed(toJson: false)
abstract class Worker with _$Worker {
  const factory Worker({
    @JsonKey(fromJson: jInt) required int id,
    @JsonKey(name: 'filial_id', fromJson: jInt) required int branchId,
    @JsonKey(name: 'full_name', fromJson: jString) required String fullName,
    @JsonKey(fromJson: jStringN) required String? phone,
    @JsonKey(fromJson: jPosition) required Position position,
    @JsonKey(name: 'hired_at', fromJson: jDateN) required DateTime? hiredAt,
    @JsonKey(name: 'is_active', fromJson: jBoolTrue) required bool isActive,
  }) = _Worker;

  factory Worker.fromJson(Map<String, dynamic> json) => _$WorkerFromJson(json);
}

@Freezed(fromJson: false, toJson: false)
abstract class WorkerInput with _$WorkerInput {
  const WorkerInput._();

  const factory WorkerInput({
    required int branchId,
    required String fullName,
    required String? phone,
    required Position position,
    required DateTime? hiredAt,
  }) = _WorkerInput;

  Map<String, Object?> toJson() => {
        'filial_id': branchId,
        'full_name': fullName,
        'phone': phone,
        'position': position.wire,
        'hired_at': hiredAt == null ? null : dateOnly(hiredAt!),
      };
}

/// Hodim kartasidagi shu oy ko'rsatkichlari (`GET /payroll/{worker_id}` →
/// `summary`).
@Freezed(toJson: false)
abstract class WorkerMonthSummary with _$WorkerMonthSummary {
  const factory WorkerMonthSummary({
    @JsonKey(fromJson: jInt) required int qty,
    @JsonKey(name: 'earned_uzs', fromJson: jDouble) required double earned,
    @JsonKey(name: 'advances_uzs', fromJson: jDouble) required double advance,
    @JsonKey(name: 'closing_uzs', fromJson: jDouble) required double balance,
  }) = _WorkerMonthSummary;

  factory WorkerMonthSummary.fromJson(Map<String, dynamic> json) =>
      _$WorkerMonthSummaryFromJson(json);
}
