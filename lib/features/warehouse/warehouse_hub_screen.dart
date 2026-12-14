import 'package:flutter/material.dart';

import '../../core/auth/access.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import 'expenses_screen.dart';
import 'finished_screen.dart';
import 'materials_screen.dart';

/// Ombor (boshliq va bosh manager): Xomashyo, Xarajatlar, Tayyor mahsulot.
class WarehouseHubScreen extends StatelessWidget {
  const WarehouseHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DefaultTabController(
      length: 3,
      child: SectionScaffold(
        section: Section.warehouse,
        title: l10n.navWarehouse,
        // Ichki tablar o'z "Faqat ko'rish" belgisini ko'rsatadi.
        accessOverride: Access.edit,
        bottom: TabBar(
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          tabs: [
            Tab(text: l10n.navMaterials),
            Tab(text: l10n.navExpenses),
            Tab(text: l10n.navFinished),
          ],
        ),
        body: const TabBarView(
          children: [
            MaterialsScreen(embedded: true),
            ExpensesScreen(embedded: true),
            FinishedScreen(embedded: true),
          ],
        ),
      ),
    );
  }
}
