import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/access.dart';
import '../../core/auth/auth_controller.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/states.dart';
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
/// qoldig'i (dona).
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final auth = ref.watch(sessionProvider);
    final branch = ref.watch(selectedBranchProvider);
    final value = ref.watch(_storeSummaryProvider(branch));
    return SectionScaffold(
      section: Section.home,
      title: l10n.section(Section.home, role: auth.me.role),
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(_storeSummaryProvider(branch)),
        builder: (d) => RefreshIndicator(
          onRefresh: () => ref.refresh(_storeSummaryProvider(branch).future),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                l10n.greeting(auth.me.fullName.split(' ').first),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              CardGrid(
                children: [
                  StatCard(
                    label: l10n.materialRemaining,
                    value: Fmt.kg(d.kg),
                    icon: Icons.inventory_2_outlined,
                    onTap: () => context.go('/materials'),
                  ),
                  StatCard(
                    label: l10n.finishedRemaining,
                    value: Fmt.pcs(d.qty),
                    icon: Icons.checkroom_outlined,
                    onTap: () => context.go('/finished'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
