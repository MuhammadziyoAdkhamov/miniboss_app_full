import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/access.dart';
import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/network/json.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/messenger.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/item_actions.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/states.dart';
import '../../core/ui/widgets/table.dart';
import '../workers/worker_models.dart';
import '../workers/workers_repository.dart';
import 'payroll_models.dart';
import 'payroll_repository.dart';

typedef PayrollKey = ({DateTime month, int? branchId, Position? position});

final payrollRowsProvider =
    FutureProvider.autoDispose.family<List<PayrollRow>, PayrollKey>(
  (ref, k) => ref
      .watch(payrollRepositoryProvider)
      .rows(month: k.month, branchId: k.branchId, position: k.position),
);

final _activeWorkersProvider =
    FutureProvider.autoDispose.family<List<Worker>, int?>(
  (ref, branchId) => ref.watch(workersRepositoryProvider).allActive(branchId),
);

DateTime _monthOf(DateTime d) => DateTime(d.year, d.month);

/// 10. Oylik va avans: oy tanlanadi; har qator — o'tgan oydan qoldiq,
/// ishladi, avans, berildi, qoldiq. Manfiy qoldiq qizil. Lavozim filtri.
class PayrollScreen extends ConsumerStatefulWidget {
  const PayrollScreen({super.key});

  @override
  ConsumerState<PayrollScreen> createState() => _PayrollScreenState();
}

class _PayrollScreenState extends ConsumerState<PayrollScreen> {
  DateTime _month = _monthOf(DateTime.now());
  Position? _position;

  Future<void> _pay({required bool advance}) async {
    final branch = ref.read(selectedBranchProvider);
    if (branch == null) return;
    final l10n = context.l10n;
    final saved = await openFormPanel<bool>(
      context,
      title: advance ? l10n.giveAdvance : l10n.paySalary,
      builder: (_) => PaymentForm(
        branchId: branch,
        advance: advance,
        initialPeriod: _month,
      ),
    );
    if (saved == true) ref.invalidate(payrollRowsProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final branch = ref.watch(selectedBranchProvider);
    final canEdit = ref.watch(accessProvider(Section.payroll)) == Access.edit;
    final key = (month: _month, branchId: branch, position: _position);
    final rows = ref.watch(payrollRowsProvider(key));
    final wide = Breakpoints.isWide(context);
    final columns = [
      ColSpec(l10n.worker, flex: 4),
      ColSpec(l10n.carryOver, flex: 3, numeric: true),
      ColSpec(l10n.worked, flex: 3, numeric: true),
      ColSpec(l10n.advance, flex: 3, numeric: true),
      ColSpec(l10n.paid, flex: 3, numeric: true),
      ColSpec(l10n.balance, flex: 3, numeric: true),
    ];
    return SectionScaffold(
      section: Section.payroll,
      title: l10n.navPayroll,
      body: Column(
        children: [
          _MonthSwitcher(
            month: _month,
            onChanged: (m) => setState(() => _month = m),
          ),
          FilterBar(
            children: [
              ChoiceChip(
                label: Text(l10n.all),
                selected: _position == null,
                onSelected: (_) => setState(() => _position = null),
              ),
              for (final p in Position.values)
                ChoiceChip(
                  label: Text(l10n.position(p)),
                  selected: _position == p,
                  onSelected: (_) => setState(() => _position = p),
                ),
            ],
          ),
          if (canEdit)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton.tonalIcon(
                      onPressed: () => _pay(advance: true),
                      icon: const Icon(Icons.payments_outlined),
                      label: Text(l10n.giveAdvance),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => _pay(advance: false),
                      icon: const Icon(Icons.account_balance_wallet_outlined),
                      label: Text(l10n.paySalary),
                    ),
                  ),
                ],
              ),
            ),
          if (wide) TableHeader(columns: columns),
          Expanded(
            child: AsyncView(
              value: rows,
              onRetry: () => ref.invalidate(payrollRowsProvider(key)),
              isEmpty: (list) => list.isEmpty,
              empty: EmptyView(text: l10n.emptyPayroll, icon: Icons.payments_outlined),
              builder: (list) => RefreshIndicator(
                onRefresh: () => ref.refresh(payrollRowsProvider(key).future),
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 32),
                  itemCount: list.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (_, i) {
                    final r = list[i];
                    void open() => context.push(
                          '/payroll/${r.workerId}?month=${monthKey(_month)}',
                        );
                    final balanceColor = r.balance < 0 ? AppTheme.danger : null;
                    if (wide) {
                      return TableRowTile(
                        columns: columns,
                        semanticLabel: r.fullName,
                        onTap: open,
                        cells: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextCell(r.fullName, bold: true),
                              TextCell(l10n.position(r.position), muted: true),
                            ],
                          ),
                          NumCell(Fmt.integer(r.carryOver)),
                          NumCell(Fmt.integer(r.earned)),
                          NumCell(Fmt.integer(r.advance)),
                          NumCell(Fmt.integer(r.paid)),
                          NumCell(Fmt.integer(r.balance), color: balanceColor),
                        ],
                      );
                    }
                    return Card(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: open,
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(r.fullName, style: Theme.of(context).textTheme.titleMedium),
                                        Text(l10n.position(r.position), style: const TextStyle(fontSize: 15)),
                                      ],
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Text(l10n.balance, style: const TextStyle(fontSize: 13)),
                                      Text(Fmt.uzs(r.balance), style: AppTheme.number(context, color: balanceColor)),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 16,
                                runSpacing: 4,
                                children: [
                                  _Mini(l10n.carryOver, r.carryOver),
                                  _Mini(l10n.worked, r.earned),
                                  _Mini(l10n.advance, r.advance),
                                  _Mini(l10n.paid, r.paid),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Mini extends StatelessWidget {
  const _Mini(this.label, this.value);

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: '$label: ', style: const TextStyle(fontSize: 14)),
          TextSpan(
            text: Fmt.integer(value),
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _MonthSwitcher extends StatelessWidget {
  const _MonthSwitcher({required this.month, required this.onChanged});

  final DateTime month;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isCurrent = month == _monthOf(DateTime.now());
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            tooltip: l10n.prevMonth,
            onPressed: () => onChanged(DateTime(month.year, month.month - 1)),
            icon: const Icon(Icons.chevron_left),
          ),
          SizedBox(
            width: 180,
            child: Text(
              l10n.monthLabel(month),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          IconButton(
            tooltip: l10n.nextMonth,
            onPressed: isCurrent
                ? null
                : () => onChanged(DateTime(month.year, month.month + 1)),
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}

/// Hodim tafsiloti: sana, partiya, model, bosqich, dona, stavka, summa.
class PayrollDetailScreen extends ConsumerStatefulWidget {
  const PayrollDetailScreen({super.key, required this.workerId, required this.month});

  final int workerId;
  final DateTime month;

  @override
  ConsumerState<PayrollDetailScreen> createState() => _PayrollDetailScreenState();
}

class _PayrollDetailScreenState extends ConsumerState<PayrollDetailScreen> {
  late Future<WorkerPayroll> _future = _load();

  Future<WorkerPayroll> _load() =>
      ref.read(payrollRepositoryProvider).worker(widget.workerId, widget.month);

  void _reload() {
    setState(() => _future = _load());
    ref.invalidate(payrollRowsProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canEdit = ref.watch(accessProvider(Section.payroll)) == Access.edit;
    return FutureBuilder<WorkerPayroll>(
      future: _future,
      builder: (context, snap) {
        final data = snap.data;
        return SectionScaffold(
          section: Section.payroll,
          title: data?.summary.fullName ?? l10n.navPayroll,
          showBranchPicker: false,
          body: snap.hasError
              ? ErrorView(error: snap.error!, onRetry: _reload)
              : data == null
                  ? const LoadingView()
                  : _body(context, data, canEdit),
        );
      },
    );
  }

  Widget _body(BuildContext context, WorkerPayroll data, bool canEdit) {
    final l10n = context.l10n;
    final row = data.summary;
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 32),
      children: [
        Text(l10n.monthLabel(widget.month), style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        CardGrid(
          children: [
            StatCard(label: l10n.carryOver, value: Fmt.uzs(row.carryOver)),
            StatCard(label: l10n.worked, value: Fmt.uzs(row.earned)),
            StatCard(label: l10n.advance, value: Fmt.uzs(row.advance)),
            StatCard(label: l10n.paid, value: Fmt.uzs(row.paid)),
            StatCard(
              label: l10n.balance,
              value: Fmt.uzs(row.balance),
              valueColor: row.balance < 0 ? AppTheme.danger : null,
            ),
          ],
        ),
        SectionTitle(l10n.workDone),
        if (data.works.isEmpty)
          Text(l10n.noRecordsYet, style: const TextStyle(fontSize: 16))
        else
          Card(
            child: Column(
              children: [
                for (final d in data.works)
                  ListTile(
                    title: Text('${d.modelName} · ${l10n.stage(d.stage)}'),
                    subtitle: Text(
                      '${Fmt.date(d.date)} · ${d.batchCode} · '
                      '${Fmt.integer(d.qty)} × ${Fmt.integer(d.rate)}',
                    ),
                    trailing: Text(Fmt.uzs(d.amount), style: AppTheme.number(context, size: 16)),
                  ),
              ],
            ),
          ),
        SectionTitle(l10n.payments),
        if (data.payments.isEmpty)
          Text(l10n.noPayments, style: const TextStyle(fontSize: 16))
        else
          Card(
            child: Column(
              children: [
                for (final p in data.payments)
                  ListTile(
                    leading: Icon(p.isAdvance ? Icons.payments_outlined : Icons.account_balance_wallet_outlined),
                    title: Text(p.isAdvance ? l10n.advance : l10n.salary),
                    subtitle: Text([Fmt.date(p.date), ?p.note].join(' · ')),
                    trailing: Text(Fmt.uzs(p.amount), style: AppTheme.number(context, size: 16)),
                    onLongPress: canEdit
                        ? () => showItemActions(
                              context,
                              title: '${p.isAdvance ? l10n.advance : l10n.salary} · ${Fmt.uzs(p.amount)}',
                              onDelete: () async {
                                try {
                                  await ref.read(payrollRepositoryProvider).deletePayment(p);
                                  showMessage(l10n.deleted);
                                  _reload();
                                } on Object catch (e) {
                                  showMessage(failureText(l10n, e), isError: true);
                                }
                              },
                            )
                        : null,
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// "Avans berish": Hodim*, Summa* (so'm), Sana*, Izoh.
/// "Oylik berish": Hodim*, Davr*, Summa* (standart — qoldiq), Sana*.
class PaymentForm extends ConsumerStatefulWidget {
  const PaymentForm({
    super.key,
    required this.branchId,
    required this.advance,
    required this.initialPeriod,
  });

  final int branchId;
  final bool advance;
  final DateTime initialPeriod;

  @override
  ConsumerState<PaymentForm> createState() => _PaymentFormState();
}

class _PaymentFormState extends ConsumerState<PaymentForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  final _amount = TextEditingController();
  final _note = TextEditingController();
  Worker? _worker;
  late DateTime _period = widget.initialPeriod;
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  /// Oylikda summa standart — tanlangan davrdagi qoldiq.
  Future<void> _fillBalance() async {
    final w = _worker;
    if (widget.advance || w == null) return;
    try {
      final data = await ref.read(payrollRepositoryProvider).worker(w.id, _period);
      if (!mounted) return;
      final balance = data.summary.balance;
      setState(() => _amount.text = balance > 0 ? Fmt.editable(balance.round()) : '');
    } on Object {
      // Qoldiq olinmasa, foydalanuvchi summani o'zi kiritadi.
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(payrollRepositoryProvider);
    final amount = Fmt.parse(_amount.text)!;
    final l10n = context.l10n;
    PaymentResult? result;
    await submit((key) async {
      if (widget.advance) {
        result = await repo.giveAdvance(
          workerId: _worker!.id,
          amount: amount,
          date: _date,
          note: _note.text.trim().isEmpty ? null : _note.text.trim(),
          key: key,
        );
        return;
      }
      result = await repo.paySalary(
        workerId: _worker!.id,
        period: _period,
        amount: amount,
        date: _date,
        key: key,
      );
    });
    final r = result;
    if (r != null && r.isNegative) {
      showMessage(
        l10n.negativeBalanceWarning(Fmt.uzs(r.balance ?? 0)),
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final workers = ref.watch(_activeWorkersProvider(widget.branchId));
    final now = DateTime.now();
    final periods = [for (var i = 0; i < 12; i++) DateTime(now.year, now.month - i)];
    return FormScaffold(
      formKey: _formKey,
      saveLabel: l10n.save,
      submitting: submitting,
      onSave: _save,
      children: [
        PickerField<Worker>(
          label: l10n.worker,
          value: _worker,
          items: workers.hasValue ? workers.requireValue : const [],
          itemLabel: (w) => w.fullName,
          itemSubtitle: (w) => l10n.position(w.position),
          serverError: serverError('worker_id'),
          onChanged: (w) {
            setState(() => _worker = w);
            unawaited(_fillBalance());
          },
        ),
        if (!widget.advance)
          PickerField<DateTime>(
            label: l10n.period,
            value: _period,
            items: periods,
            itemLabel: l10n.monthLabel,
            searchable: false,
            onChanged: (p) {
              setState(() => _period = p);
              unawaited(_fillBalance());
            },
          ),
        NumberInput(
          controller: _amount,
          label: l10n.amountUzs,
          required: true,
          suffixText: l10n.currencyUzs,
          serverError: serverError('amount'),
          onChanged: (_) => clearServerError('amount'),
        ),
        DateInput(
          label: l10n.date,
          value: _date,
          onChanged: (d) => setState(() => _date = d),
        ),
        if (widget.advance) TextInput(controller: _note, label: l10n.note, maxLines: 2),
      ],
    );
  }
}
