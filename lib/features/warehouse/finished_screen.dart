import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/access.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/paged_list.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/states.dart';
import '../production/production_providers.dart';
import 'warehouse_models.dart';
import 'warehouse_providers.dart';
import 'warehouse_repository.dart';

/// 8. Tayyor mahsulot ombori: model bo'yicha qoldiq (rasm, nomi, dona).
/// Modelga bosilsa — harakatlar tarixi (upakovkadan kirim, sotuv).
///
/// Backendda "sotuvchiga chiqarish" alohida amal emas: sotuvchi to'g'ridan
/// filial omboridan sotadi (FIFO), shuning uchun chiqim — sotuv.
class FinishedScreen extends ConsumerWidget {
  const FinishedScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final branch = ref.watch(selectedBranchProvider);
    final value = ref.watch(finishedStockProvider(branch));
    return SectionScaffold(
      section: Section.finished,
      title: l10n.navFinished,
      embedded: embedded,
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(finishedStockProvider(branch)),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(text: l10n.emptyFinished, icon: Icons.checkroom_outlined),
        builder: (items) => RefreshIndicator(
          onRefresh: () => ref.refresh(finishedStockProvider(branch).future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 32),
            children: [
              StatCard(
                label: l10n.finishedTotal,
                value: Fmt.pcs(items.fold(0, (a, b) => a + b.qty)),
                icon: Icons.inventory_outlined,
              ),
              const SizedBox(height: 12),
              for (final s in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      leading: ModelImage(url: s.imageUrl, name: s.modelName, size: 52),
                      title: Text(s.modelName),
                      trailing: Text(Fmt.pcs(s.qty), style: AppTheme.number(context)),
                      onTap: () => context.push('/finished/${s.modelId}'),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Model harakatlari: upakovkadan kirim, sotuv, sotuv bekor qilindi.
class MovementsScreen extends ConsumerWidget {
  const MovementsScreen({super.key, required this.modelId});

  final int modelId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final branch = ref.watch(selectedBranchProvider);
    final model = ref.watch(modelByIdProvider(modelId));
    final scheme = Theme.of(context).colorScheme;
    String reason(StockMovement m) => switch (m.reason) {
          MoveReason.production => l10n.moveProduction,
          MoveReason.sale => l10n.moveSale,
          MoveReason.saleCancel => l10n.moveSaleCancel,
          MoveReason.other => l10n.movements,
        };
    return SectionScaffold(
      section: Section.finished,
      title: model.hasValue ? model.requireValue.title : l10n.movements,
      showBranchPicker: false,
      body: PagedListView<StockMovement>(
        filterKey: branch,
        emptyText: l10n.noMovements,
        fetch: (page) => ref
            .read(warehouseRepositoryProvider)
            .movements(modelId: modelId, page: page, branchId: branch),
        itemBuilder: (context, m) {
          final color = m.isIncoming ? AppTheme.success : scheme.error;
          return Card(
            child: ListTile(
              leading: Icon(m.isIncoming ? Icons.south_west : Icons.north_east, color: color),
              title: Text(reason(m)),
              subtitle: Text(
                [
                  Fmt.date(m.date),
                  if (m.refId != null) '#${m.refId}',
                  if (branch == null && m.branchId != null) '${m.branchId}-filial',
                ].join(' · '),
              ),
              trailing: Text(
                '${m.isIncoming ? '+' : '−'}${Fmt.integer(m.qtyDelta.abs())}',
                style: AppTheme.number(context, color: color),
              ),
            ),
          );
        },
      ),
    );
  }
}
