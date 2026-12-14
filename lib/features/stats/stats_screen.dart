import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/access.dart';
import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/states.dart';
import '../production/production_models.dart';
import 'charts.dart';
import 'stats_models.dart';
import 'stats_repository.dart';

/// 13. Statistika (faqat boshliq). Tepada davr (Bugun, Hafta, Oy, Oraliq)
/// va filial. Har bir raqamga bosilsa — uning ortidagi batafsil ro'yxat.
class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key, this.initialTab = 0});

  final int initialTab;

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen>
    with SingleTickerProviderStateMixin {
  static const _tabCount = 8;
  static const profitTab = 6;
  late final TabController _tabs = TabController(
    length: _tabCount,
    vsync: this,
    initialIndex: widget.initialTab.clamp(0, _tabCount - 1),
  );
  StatsPeriod _period = StatsPeriod.month;
  DateTimeRange? _range;

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 3),
      lastDate: now,
      initialDateRange: _range,
    );
    if (picked != null) {
      setState(() {
        _range = picked;
        _period = StatsPeriod.range;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final branch = ref.watch(selectedBranchProvider);
    final filter = StatsFilter.of(
      _period,
      today: DateTime.now(),
      branchId: branch,
      from: _range?.start,
      to: _range?.end,
    );
    final tabNames = [
      l10n.statsOverview,
      l10n.navProduction,
      l10n.statsWorkers,
      l10n.navWarehouse,
      l10n.navSales,
      l10n.statsFinance,
      l10n.statsNetProfit,
      l10n.statsBatchCosts,
    ];
    return SectionScaffold(
      section: Section.stats,
      title: l10n.navStats,
      accessOverride: Access.edit,
      bottom: TabBar(
        controller: _tabs,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        tabs: [for (final t in tabNames) Tab(text: t)],
      ),
      body: Column(
        children: [
          FilterBar(
            children: [
              for (final p in StatsPeriod.values)
                ChoiceChip(
                  label: Text(switch (p) {
                    StatsPeriod.today => l10n.periodToday,
                    StatsPeriod.week => l10n.periodWeek,
                    StatsPeriod.month => l10n.periodMonth,
                    StatsPeriod.range => _range == null
                        ? l10n.periodRange
                        : '${Fmt.date(_range!.start)} – ${Fmt.date(_range!.end)}',
                  }),
                  selected: _period == p,
                  onSelected: (_) {
                    if (p == StatsPeriod.range) {
                      _pickRange();
                    } else {
                      setState(() => _period = p);
                    }
                  },
                ),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabs,
              children: [
                _OverviewTab(filter: filter, onOpenTab: _tabs.animateTo),
                _ProductionTab(filter: filter),
                _WorkersTab(filter: filter),
                _StockTab(filter: filter),
                _SalesTab(filter: filter),
                _FinanceTab(filter: filter),
                _ProfitTab(filter: filter),
                _BatchCostsTab(branchId: branch),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Tab qobig'i: aylantiriladigan ro'yxat + pastga tortib yangilash.
class _TabBody<T> extends ConsumerWidget {
  const _TabBody({
    required this.provider,
    required this.builder,
  });

  final FutureProvider<T> provider;
  final List<Widget> Function(BuildContext context, T data) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(provider);
    return AsyncView<T>(
      value: value,
      onRetry: () => ref.invalidate(provider),
      builder: (data) => RefreshIndicator(
        onRefresh: () => ref.refresh(provider.future),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 32),
          children: builder(context, data),
        ),
      ),
    );
  }
}

class _OverviewTab extends StatelessWidget {
  const _OverviewTab({required this.filter, required this.onOpenTab});

  final StatsFilter filter;
  final void Function(int) onOpenTab;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _TabBody<StatsOverview>(
      provider: statsOverviewProvider(filter),
      builder: (context, o) => [
        CardGrid(
          children: [
            StatCard(
              label: l10n.statProduced,
              value: Fmt.pcs(o.producedQty),
              icon: Icons.precision_manufacturing_outlined,
              onTap: () => onOpenTab(1),
            ),
            StatCard(
              label: l10n.statSold,
              value: Fmt.uzs(o.soldUzs),
              note: Fmt.pcs(o.soldQty),
              icon: Icons.point_of_sale_outlined,
              onTap: () => onOpenTab(4),
            ),
            StatCard(
              label: l10n.statMaterialPurchase,
              value: Fmt.uzs(o.materialUzs),
              icon: Icons.inventory_2_outlined,
              onTap: () => onOpenTab(5),
            ),
            StatCard(
              label: l10n.navExpenses,
              value: Fmt.uzs(o.expenseUzs),
              icon: Icons.receipt_long_outlined,
              onTap: () => onOpenTab(5),
            ),
            StatCard(
              label: l10n.statPayroll,
              value: Fmt.uzs(o.payrollUzs),
              icon: Icons.payments_outlined,
              onTap: () => onOpenTab(2),
            ),
            StatCard(
              label: l10n.statProfit,
              value: Fmt.uzs(o.profitUzs),
              note: l10n.profitNote,
              icon: Icons.account_balance_outlined,
              valueColor: o.profitUzs < 0 ? AppTheme.danger : AppTheme.success,
              onTap: () => onOpenTab(5),
            ),
            StatCard(
              label: l10n.statCostOfGoods,
              value: Fmt.uzs(o.costOfGoodsUzs),
              icon: Icons.calculate_outlined,
              onTap: () => onOpenTab(_StatsScreenState.profitTab),
            ),
            StatCard(
              label: l10n.statsNetProfit,
              value: Fmt.uzs(o.netProfitUzs),
              note: l10n.netProfitNote,
              icon: Icons.trending_up,
              valueColor: o.netProfitUzs < 0 ? AppTheme.danger : AppTheme.success,
              onTap: () => onOpenTab(_StatsScreenState.profitTab),
            ),
          ],
        ),
      ],
    );
  }
}

class _ProductionTab extends StatelessWidget {
  const _ProductionTab({required this.filter});

  final StatsFilter filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _TabBody<StatsProduction>(
      provider: statsProductionProvider(filter),
      builder: (context, p) => [
        SectionTitle(l10n.dailyProduction),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: DailyLineChart(
              labels: [for (final d in p.daily) d.label],
              values: [for (final d in p.daily) d.value],
              unit: l10n.pcsUnit,
              format: Fmt.pcs,
            ),
          ),
        ),
        SectionTitle(l10n.waitingInStages),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: SimpleBarChart(
              labels: [for (final s in Stage.values) l10n.stage(s)],
              values: [for (final s in Stage.values) (p.waiting[s] ?? 0).toDouble()],
              unit: l10n.pcsUnit,
              format: Fmt.pcs,
              color: AppTheme.warning,
            ),
          ),
        ),
        SectionTitle(l10n.byModel),
        _NamedTable(
          rows: p.byModel,
          qtyLabel: l10n.qty,
          formatQty: Fmt.pcs,
        ),
        SectionTitle(l10n.defectsByStage),
        _NamedTable(
          rows: [
            for (final e in p.defects.entries)
              NamedValue(name: l10n.stage(e.key), qty: e.value.toDouble()),
          ],
          qtyLabel: l10n.defect,
          formatQty: Fmt.pcs,
        ),
      ],
    );
  }
}

class _WorkersTab extends StatelessWidget {
  const _WorkersTab({required this.filter});

  final StatsFilter filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _TabBody<StatsWorkers>(
      provider: statsWorkersProvider(filter),
      builder: (context, w) => [
        CardGrid(
          children: [
            for (final b in w.byBranch)
              StatCard(
                label: b.name,
                value: Fmt.integer(b.qty),
                note: l10n.activeWorkers,
                icon: Icons.groups_outlined,
              ),
          ],
        ),
        SectionTitle(l10n.byPosition),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final p in Position.values)
              Chip(label: Text('${l10n.position(p)}: ${w.byPosition[p] ?? 0}')),
          ],
        ),
        SectionTitle(l10n.ranking),
        if (w.ranking.isEmpty)
          Text(l10n.noDataForPeriod, style: const TextStyle(fontSize: 16))
        else
          Card(
            child: Column(
              children: [
                for (var i = 0; i < w.ranking.length; i++)
                  ListTile(
                    leading: CircleAvatar(child: Text('${i + 1}')),
                    title: Text(w.ranking[i].name),
                    subtitle: Text(
                      '${l10n.position(w.ranking[i].position)} · ${Fmt.pcs(w.ranking[i].qty)}'
                      ' · ${l10n.advance}: ${Fmt.uzs(w.ranking[i].advance)}',
                    ),
                    trailing: Text(
                      Fmt.uzs(w.ranking[i].earned),
                      style: AppTheme.number(context, size: 16),
                    ),
                  ),
              ],
            ),
          ),
        SectionTitle(l10n.idleWorkers),
        if (w.idle.isEmpty)
          Text(l10n.noIdleWorkers, style: const TextStyle(fontSize: 16))
        else
          Card(
            child: Column(
              children: [
                for (final r in w.idle)
                  ListTile(
                    leading: const Icon(Icons.person_off_outlined),
                    title: Text(r.name),
                    subtitle: Text(l10n.position(r.position)),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _StockTab extends StatelessWidget {
  const _StockTab({required this.filter});

  final StatsFilter filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _TabBody<StatsStock>(
      provider: statsStockProvider(filter),
      builder: (context, s) => [
        SectionTitle(
          l10n.materialRemaining,
          trailing: Text(
            Fmt.uzs(s.materials.fold(0.0, (a, b) => a + b.amount)),
            style: AppTheme.number(context, size: 16),
          ),
        ),
        _NamedTable(
          rows: s.materials,
          qtyLabel: l10n.kg,
          formatQty: Fmt.kg,
          showAmount: true,
        ),
        SectionTitle(l10n.finishedByBranch),
        _NamedTable(rows: s.finished, qtyLabel: l10n.qty, formatQty: Fmt.pcs, showAmount: true),
      ],
    );
  }
}

class _SalesTab extends StatelessWidget {
  const _SalesTab({required this.filter});

  final StatsFilter filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _TabBody<StatsSales>(
      provider: statsSalesProvider(filter),
      builder: (context, s) => [
        SectionTitle(l10n.dailySales),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: DailyLineChart(
              labels: [for (final d in s.daily) d.label],
              values: [for (final d in s.daily) d.value2],
              unit: l10n.currencyUzs,
              format: Fmt.uzs,
            ),
          ),
        ),
        SectionTitle(l10n.byModel),
        _NamedTable(rows: s.byModel, qtyLabel: l10n.qty, formatQty: Fmt.pcs, showAmount: true),
        SectionTitle(l10n.byCustomer),
        _NamedTable(rows: s.byCustomer, qtyLabel: l10n.qty, formatQty: Fmt.pcs, showAmount: true),
      ],
    );
  }
}

class _FinanceTab extends StatelessWidget {
  const _FinanceTab({required this.filter});

  final StatsFilter filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _TabBody<StatsFinance>(
      provider: statsFinanceProvider(filter),
      builder: (context, f) {
        final series = [
          l10n.statMaterialPurchase,
          l10n.navExpenses,
          l10n.statPayroll,
          l10n.advance,
          l10n.revenue,
        ];
        String monthName(String key) {
          final d = DateTime.tryParse('$key-01');
          return d == null ? key : l10n.monthShort(d.month);
        }

        return [
          SectionTitle(l10n.byMonths),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: GroupedBarChart(
                groups: [for (final m in f.months) monthName(m.month)],
                seriesNames: series,
                unit: l10n.currencyUzs,
                values: [
                  for (final m in f.months)
                    [m.material, m.expenses, m.payroll, m.advance, m.revenue],
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingTextStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.black87),
                dataTextStyle: const TextStyle(fontSize: 15, color: Colors.black87),
                columns: [
                  DataColumn(label: Text(l10n.month)),
                  for (final s in series) DataColumn(label: Text(s), numeric: true),
                ],
                rows: [
                  for (final m in f.months)
                    DataRow(
                      cells: [
                        DataCell(Text(monthName(m.month))),
                        for (final v in [m.material, m.expenses, m.payroll, m.advance, m.revenue])
                          DataCell(Text(Fmt.integer(v))),
                      ],
                    ),
                ],
              ),
            ),
          ),
          SectionTitle(l10n.expensesByName),
          _NamedTable(
            rows: f.expensesByName,
            qtyLabel: '',
            formatQty: (_) => '',
            showAmount: true,
            hideQty: true,
          ),
        ];
      },
    );
  }
}

class _ProfitTab extends StatelessWidget {
  const _ProfitTab({required this.filter});

  final StatsFilter filter;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _TabBody<StatsProfit>(
      provider: statsProfitProvider(filter),
      builder: (context, p) => [
        CardGrid(
          children: [
            StatCard(
              label: l10n.revenue,
              value: Fmt.uzs(p.revenue),
              note: Fmt.pcs(p.qty),
              icon: Icons.point_of_sale_outlined,
            ),
            StatCard(
              label: l10n.costLabel,
              value: Fmt.uzs(p.cost),
              icon: Icons.calculate_outlined,
            ),
            StatCard(
              label: l10n.statsNetProfit,
              value: Fmt.uzs(p.profit),
              note: '${l10n.margin}: ${Fmt.integer(p.marginPercent)} %',
              icon: Icons.trending_up,
              valueColor: p.profit < 0 ? AppTheme.danger : AppTheme.success,
            ),
          ],
        ),
        SectionTitle(l10n.dailyProfit),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: DailyLineChart(
              labels: [for (final d in p.byDay) d.name],
              values: [for (final d in p.byDay) d.profit],
              unit: l10n.currencyUzs,
              format: Fmt.uzs,
            ),
          ),
        ),
        SectionTitle(l10n.byModel),
        _ProfitTable(rows: p.byModel),
        SectionTitle(l10n.byBranch),
        _ProfitTable(rows: p.byBranch),
      ],
    );
  }
}

/// Model / filial bo'yicha: tushum − tannarx = foyda.
class _ProfitTable extends StatelessWidget {
  const _ProfitTable({required this.rows});

  final List<ProfitRow> rows;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (rows.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(l10n.noDataForPeriod, style: const TextStyle(fontSize: 16)),
      );
    }
    return Card(
      child: Column(
        children: [
          for (final r in rows)
            ListTile(
              title: Text(r.name),
              subtitle: Text(
                '${Fmt.pcs(r.qty)} · ${l10n.revenue}: ${Fmt.uzs(r.revenue)}'
                ' · ${l10n.costLabel}: ${Fmt.uzs(r.cost)}',
              ),
              trailing: Text(
                Fmt.uzs(r.profit),
                style: AppTheme.number(
                  context,
                  size: 16,
                  color: r.profit < 0 ? AppTheme.danger : AppTheme.success,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Partiyalar tannarxi. Davr filtri ta'sir qilmaydi — hozirgi holat.
class _BatchCostsTab extends ConsumerStatefulWidget {
  const _BatchCostsTab({required this.branchId});

  final int? branchId;

  @override
  ConsumerState<_BatchCostsTab> createState() => _BatchCostsTabState();
}

class _BatchCostsTabState extends ConsumerState<_BatchCostsTab> {
  bool _inStock = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final provider = batchCostsProvider(
      BatchCostsFilter(branchId: widget.branchId, inStock: _inStock),
    );
    final value = ref.watch(provider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
          child: FilterChip(
            label: Text(l10n.onlyInStock),
            selected: _inStock,
            onSelected: (v) => setState(() => _inStock = v),
          ),
        ),
        Expanded(
          child: AsyncView<List<BatchCostRow>>(
            value: value,
            onRetry: () => ref.invalidate(provider),
            isEmpty: (list) => list.isEmpty,
            empty: EmptyView(text: l10n.noBatchCosts, icon: Icons.calculate_outlined),
            builder: (rows) => RefreshIndicator(
              onRefresh: () => ref.refresh(provider.future),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 32),
                children: [
                  for (final r in rows)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _BatchCostTile(row: r),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BatchCostTile extends StatelessWidget {
  const _BatchCostTile({required this.row});

  final BatchCostRow row;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final c = row.cost;
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        onTap: row.batchId == 0 ? null : () => context.push('/production/${row.batchId}'),
        title: Text(
          [row.code, ?row.modelName].join(' · '),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '${l10n.materialUnit} ${Fmt.integer(c.materialUnit)}'
            ' + ${l10n.wagesUnit.toLowerCase()} ${Fmt.integer(c.wagesUnit)}'
            ' + ${l10n.overheadUnit.toLowerCase()} ${Fmt.integer(c.overheadUnit)}\n'
            '${l10n.producedShort}: ${Fmt.integer(c.producedQty)} · '
            '${l10n.soldShort}: ${Fmt.integer(c.soldQty)} · '
            '${l10n.inStockShort}: ${Fmt.integer(c.availableQty)}',
            style: const TextStyle(fontSize: 15),
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(Fmt.uzs(c.unitCost), style: AppTheme.number(context, size: 17)),
            Text(l10n.perUnitNote, style: const TextStyle(fontSize: 13)),
          ],
        ),
      ),
    );
  }
}

/// Nom → son/summa jadvali.
class _NamedTable extends StatelessWidget {
  const _NamedTable({
    required this.rows,
    required this.qtyLabel,
    required this.formatQty,
    this.showAmount = false,
    this.hideQty = false,
  });

  final List<NamedValue> rows;
  final String qtyLabel;
  final String Function(double) formatQty;
  final bool showAmount;
  final bool hideQty;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (rows.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(l10n.noDataForPeriod, style: const TextStyle(fontSize: 16)),
      );
    }
    return Card(
      child: Column(
        children: [
          for (final r in rows)
            ListTile(
              title: Text(r.name),
              subtitle: r.extra == null ? null : Text(r.extra!),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (!hideQty)
                    Text(formatQty(r.qty), style: AppTheme.number(context, size: 16)),
                  if (showAmount)
                    Text(
                      Fmt.uzs(r.amount),
                      style: hideQty
                          ? AppTheme.number(context, size: 16)
                          : const TextStyle(fontSize: 14),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
