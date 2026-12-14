import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/enums.dart';
import '../../core/network/api_client.dart';
import '../../core/network/json.dart';
import '../../core/network/providers.dart';
import 'payroll_models.dart';

/// To'lov natijasi: qoldiq manfiy bo'lsa backend `warning` qaytaradi.
class PaymentResult {
  const PaymentResult({required this.warning, required this.balance});

  final String? warning;
  final double? balance;

  bool get isNegative => warning == 'NEGATIVE_BALANCE';
}

class PayrollRepository {
  PayrollRepository(this._api);

  final ApiClient _api;

  /// Oylik hisobot. Lavozim filtri ilovada qo'llanadi.
  Future<List<PayrollRow>> rows({
    required DateTime month,
    int? branchId,
    Position? position,
  }) async {
    final json = await _api.get(
      '/payroll',
      query: {'month': monthKey(month), 'filial_id': branchId},
    );
    final rows = asList(json['rows']).map(PayrollRow.fromJson);
    return [
      for (final r in rows)
        if (position == null || r.position == position) r,
    ];
  }

  Future<WorkerPayroll> worker(int workerId, DateTime month) async =>
      WorkerPayroll.fromJson(
        await _api.get('/payroll/$workerId', query: {'month': monthKey(month)}),
      );

  Future<PaymentResult> giveAdvance({
    required int workerId,
    required double amount,
    required DateTime date,
    required String? note,
    required String key,
  }) async {
    final json = await _api.post(
      '/advances',
      idempotencyKey: key,
      data: {
        'worker_id': workerId,
        'amount_uzs': amount.round(),
        'date': dateOnly(date),
        'note': note,
      },
    );
    return _result(json);
  }

  Future<PaymentResult> paySalary({
    required int workerId,
    required DateTime period,
    required double amount,
    required DateTime date,
    required String key,
  }) async {
    final json = await _api.post(
      '/salary-payments',
      idempotencyKey: key,
      data: {
        'worker_id': workerId,
        'period': monthKey(period),
        'amount_uzs': amount.round(),
        'date': dateOnly(date),
      },
    );
    return _result(json);
  }

  PaymentResult _result(Map<String, dynamic> json) => PaymentResult(
        warning: asStringOrNull(json['warning']),
        balance: asDoubleOrNull(json['balance_uzs']),
      );

  Future<void> deletePayment(Payment p) => p.isAdvance
      ? _api.delete('/advances/${p.id}')
      : _api.delete('/salary-payments/${p.id}');
}

final payrollRepositoryProvider = Provider<PayrollRepository>(
  (ref) => PayrollRepository(ref.watch(apiClientProvider)),
);
