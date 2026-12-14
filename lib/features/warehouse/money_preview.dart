import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/theme.dart';
import 'warehouse_providers.dart';

/// Dollar tanlanganda jonli so'm qiymati:
/// "≈ 14 606 544 so'm (kurs 12 172,12)". Kurs `GET /currency-rates?date=`.
class UzsPreview extends ConsumerWidget {
  const UzsPreview({
    super.key,
    required this.amountUsd,
    required this.date,
    required this.currency,
  });

  final double? amountUsd;
  final DateTime date;
  final Currency currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (currency != Currency.usd) return const SizedBox.shrink();
    final l10n = context.l10n;
    final rate = ref.watch(rateProvider(rateKey(date)));
    final scheme = Theme.of(context).colorScheme;
    final Widget child = rate.when(
      skipLoadingOnReload: true,
      loading: () => Text(l10n.rateLoading, style: const TextStyle(fontSize: 16)),
      error: (_, _) => TextButton.icon(
        onPressed: () => ref.invalidate(rateProvider(rateKey(date))),
        icon: const Icon(Icons.refresh),
        label: Text(l10n.retry),
      ),
      data: (r) => Text(
        l10n.approxUzs(
          Fmt.uzs((amountUsd ?? 0) * r.usdToUzs),
          Fmt.decimal(r.usdToUzs, fixed: true),
        ),
        style: AppTheme.number(context, color: scheme.primary, size: 18),
      ),
    );
    return Semantics(liveRegion: true, child: child);
  }
}
