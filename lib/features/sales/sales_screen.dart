import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/access.dart';
import '../../core/auth/auth_controller.dart';
import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/messenger.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/item_actions.dart';
import '../../core/ui/widgets/paged_list.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import 'sales_models.dart';
import 'sales_providers.dart';
import 'sales_repository.dart';

/// 9. Sotuv — sotuvchining bosh ekrani: zaxira (dona), bugungi sotuv
/// (dona va so'm) va sotuvlar tarixi. Sotuvni bosib turib "Bekor qilish".
class SalesScreen extends ConsumerStatefulWidget {
  const SalesScreen({super.key});

  @override
  ConsumerState<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends ConsumerState<SalesScreen> {
  final _controller = PagedController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _refresh() {
    _controller.refresh();
    ref.invalidate(sellerSummaryProvider);
    ref.invalidate(sellerStockProvider);
  }

  Future<void> _newSale() async {
    final saved = await context.push<bool>('/sales/new');
    if (saved == true) _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final role = ref.watch(sessionProvider).me.role;
    final isSeller = role == Role.seller;
    return SectionScaffold(
      section: Section.sales,
      title: l10n.navSales,
      onAdd: isSeller ? _newSale : null,
      addLabel: l10n.sell,
      body: PagedListView<Sale>(
        controller: _controller,
        header: isSeller ? const _SellerDashboard() : null,
        emptyText: l10n.emptySales,
        emptyActionLabel: isSeller ? l10n.sell : null,
        onEmptyAction: isSeller ? _newSale : null,
        fetch: (page) => ref.read(salesRepositoryProvider).sales(page: page),
        itemBuilder: (context, s) => SaleTile(
          sale: s,
          onLongPress: isSeller && !s.isCancelled ? () => _cancel(s) : null,
        ),
      ),
    );
  }

  Future<void> _cancel(Sale s) async {
    final l10n = context.l10n;
    await showItemActions(
      context,
      title: '${s.customerName} · ${Fmt.uzs(s.totalUzs)}',
      extra: [
        ItemAction(
          label: l10n.cancelSale,
          icon: Icons.undo,
          destructive: true,
          onTap: () async {
            final ok = await confirmDialog(
              context,
              title: l10n.cancelSale,
              message: l10n.confirmCancelSale(Fmt.pcs(s.totalQty)),
              confirmLabel: l10n.cancelSale,
              destructive: true,
            );
            if (!ok) return;
            try {
              await ref.read(salesRepositoryProvider).cancelSale(s.id);
              showMessage(l10n.saleCancelled);
              _refresh();
            } on Object catch (e) {
              showMessage(failureText(l10n, e), isError: true);
            }
          },
        ),
      ],
    );
  }
}

/// Sotuv qatori (tarix va mijoz sahifasida).
class SaleTile extends StatelessWidget {
  const SaleTile({
    super.key,
    required this.sale,
    this.onLongPress,
  });

  final Sale sale;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final s = sale;
    final items = s.items.map((i) => '${i.modelName} × ${i.qty}').join(', ');
    return Card(
      child: ListTile(
        onTap: onLongPress,
        onLongPress: onLongPress,
        title: Text(
          s.customerName,
          style: TextStyle(
            decoration: s.isCancelled ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(Fmt.date(s.date)),
            Text(items, maxLines: 2, overflow: TextOverflow.ellipsis),
            if (s.isCancelled) ...[
              const SizedBox(height: 4),
              StatusBadge(l10n.cancelled, color: scheme.error),
            ],
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              Fmt.uzs(s.totalUzs),
              style: AppTheme.number(
                context,
                size: 17,
                color: s.isCancelled ? scheme.outline : null,
              ),
            ),
            Text(Fmt.pcs(s.totalQty), style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

class _SellerDashboard extends ConsumerWidget {
  const _SellerDashboard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final value = ref.watch(sellerSummaryProvider);
    final d = value.hasValue ? value.requireValue : null;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: CardGrid(
        children: [
          StatCard(
            label: l10n.myStock,
            value: d == null ? '…' : Fmt.pcs(d.stock),
            icon: Icons.inventory_outlined,
            onTap: () => context.go('/stock'),
          ),
          StatCard(
            label: l10n.todaySales,
            value: d == null ? '…' : Fmt.uzs(d.todayUzs),
            note: d == null ? null : Fmt.pcs(d.todayQty),
            icon: Icons.trending_up,
            valueColor: AppTheme.success,
          ),
        ],
      ),
    );
  }
}
