import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/access.dart';
import '../../core/auth/auth_controller.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/states.dart';
import '../warehouse/expenses_screen.dart';
import '../warehouse/materials_screen.dart';
import '../warehouse/warehouse_repository.dart';

/// Omborchi bosh ekrani: xomashyo qoldig'i (kg) va tayyor mahsulot (dona).
final _storeSummaryProvider =
    FutureProvider.autoDispose.family<({double kg, int qty}), int?>((ref, branch) async {
  final repo = ref.watch(warehouseRepositoryProvider);
  final kgFuture = repo.materialRemainingKg(branch);
  final finished = await repo.finishedStock(branchId: branch);
  return (kg: await kgFuture, qty: finished.fold<int>(0, (a, b) => a + b.qty));
});

/// 2. Bosh ekran — omborchi: xomashyo qoldig'i (kg), tayyor mahsulot
/// qoldig'i (dona) va eng ko'p qilinadigan ishlar uchun katta tugmalar.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final auth = ref.watch(sessionProvider);
    final branch = ref.watch(selectedBranchProvider);
    final value = ref.watch(_storeSummaryProvider(branch));
    final canAddMaterial = ref.watch(accessProvider(Section.materials)) == Access.edit;
    final canAddExpense = ref.watch(accessProvider(Section.expenses)) == Access.edit;

    Future<void> open(String title, Widget Function(int branch) form) async {
      if (branch == null) return;
      final saved = await openFormPanel<bool>(
        context,
        title: title,
        builder: (_) => form(branch),
      );
      if (saved == true) ref.invalidate(_storeSummaryProvider(branch));
    }

    return SectionScaffold(
      section: Section.home,
      title: l10n.section(Section.home, role: auth.me.role),
      // Bosh sahifada o'zgartiriladigan narsa yo'q — "Faqat ko'rish"
      // belgisi chalg'itadi.
      accessOverride: Access.edit,
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(_storeSummaryProvider(branch)),
        builder: (d) => RefreshIndicator(
          onRefresh: () => ref.refresh(_storeSummaryProvider(branch).future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
            children: [
              Text(
                l10n.greeting(auth.me.fullName.split(' ').first),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.ink2),
              ),
              const SizedBox(height: 14),
              CardGrid(
                children: [
                  StatCard(
                    label: l10n.materialRemaining,
                    value: Fmt.kg(d.kg),
                    icon: Icons.inventory_2_rounded,
                    tint: AppColors.indigo,
                    onTap: () => context.go('/materials'),
                  ),
                  StatCard(
                    label: l10n.finishedRemaining,
                    value: Fmt.pcs(d.qty),
                    icon: Icons.checkroom_rounded,
                    tint: AppColors.teal,
                    onTap: () => context.go('/finished'),
                  ),
                ],
              ),
              if (canAddMaterial || canAddExpense) ...[
                SectionTitle(l10n.quickActions),
                Card(
                  child: Column(
                    children: [
                      if (canAddMaterial)
                        _ActionTile(
                          icon: Icons.add_box_rounded,
                          color: AppColors.primary,
                          label: l10n.newMaterial,
                          onTap: () => open(
                            l10n.newMaterial,
                            (b) => MaterialForm(branchId: b),
                          ),
                        ),
                      if (canAddMaterial && canAddExpense) const Divider(indent: 70),
                      if (canAddExpense)
                        _ActionTile(
                          icon: Icons.receipt_long_rounded,
                          color: AppColors.pink,
                          label: l10n.newExpense,
                          onTap: () => open(
                            l10n.newExpense,
                            (b) => ExpenseForm(branchId: b),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minTileHeight: 68,
      leading: IconBadge(icon, color: color, size: 42),
      title: Text(label, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.ink3),
      onTap: onTap,
    );
  }
}
