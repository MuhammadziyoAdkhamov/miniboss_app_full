import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/json.dart';
import 'warehouse_models.dart';
import 'warehouse_repository.dart';

/// Sana bo'yicha dollar kursi (`2026-12-14` kaliti bilan).
final rateProvider = FutureProvider.autoDispose.family<CurrencyRate, String>(
  (ref, day) =>
      ref.watch(warehouseRepositoryProvider).rate(DateTime.parse(day)),
);

/// Kurs so'rovi uchun kalit.
String rateKey(DateTime d) => dateOnly(d);

/// Tayyor mahsulot qoldig'i (filial bo'yicha).
final finishedStockProvider =
    FutureProvider.autoDispose.family<List<FinishedStock>, int?>(
  (ref, branchId) =>
      ref.watch(warehouseRepositoryProvider).finishedStock(branchId: branchId),
);

/// Oy xarajatlari jami: kalit — (filial, `2026-12`).
final expenseMonthTotalProvider =
    FutureProvider.autoDispose.family<double, (int?, String)>(
  (ref, key) => ref.watch(warehouseRepositoryProvider).monthExpenseTotal(
        branchId: key.$1,
        month: DateTime.parse('${key.$2}-01'),
      ),
);
