import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'sales_models.dart';
import 'sales_repository.dart';

/// Sotuvchi zaxirasi va narxlari.
final sellerStockProvider = FutureProvider.autoDispose<List<SellerStock>>(
  (ref) => ref.watch(salesRepositoryProvider).stock(),
);

/// Mijozlar qidiruvi (sotuv 1-qadami).
final customerSearchProvider =
    FutureProvider.autoDispose.family<List<Customer>, String>(
  (ref, query) async => (await ref
          .watch(salesRepositoryProvider)
          .customers(page: 1, query: query, limit: 50))
      .items,
);

final customerProvider = FutureProvider.autoDispose.family<Customer, int>(
  (ref, id) => ref.watch(salesRepositoryProvider).customer(id),
);

/// Sotuvchi bosh ekrani ko'rsatkichlari.
final sellerSummaryProvider =
    FutureProvider.autoDispose<({int stock, int todayQty, double todayUzs})>(
  (ref) => ref.watch(salesRepositoryProvider).sellerSummary(),
);
