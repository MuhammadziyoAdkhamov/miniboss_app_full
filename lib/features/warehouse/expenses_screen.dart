import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/access.dart';
import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/network/json.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/messenger.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/item_actions.dart';
import '../../core/ui/widgets/paged_list.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import 'money_preview.dart';
import 'warehouse_models.dart';
import 'warehouse_providers.dart';
import 'warehouse_repository.dart';

/// 4. Xarajatlar: oylar bo'yicha guruhlanadi, har oy uchun jami so'mda.
class ExpensesScreen extends ConsumerStatefulWidget {
  const ExpensesScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends ConsumerState<ExpensesScreen> {
  final _controller = PagedController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _refresh() {
    _controller.refresh();
    ref.invalidate(expenseMonthTotalProvider);
  }

  Future<void> _openForm([Expense? e]) async {
    final branch = e?.branchId ?? ref.read(selectedBranchProvider);
    if (branch == null) return;
    final l10n = context.l10n;
    final saved = await openFormPanel<bool>(
      context,
      title: e == null ? l10n.newExpense : e.name,
      builder: (_) => ExpenseForm(branchId: branch, expense: e),
    );
    if (saved == true) _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final branch = ref.watch(selectedBranchProvider);
    final canEdit = ref.watch(accessProvider(Section.expenses)) == Access.edit;
    return SectionScaffold(
      section: Section.expenses,
      title: l10n.navExpenses,
      embedded: widget.embedded,
      onAdd: _openForm,
      addLabel: l10n.newExpense,
      body: PagedListView<Expense>(
        controller: _controller,
        filterKey: branch,
        emptyText: l10n.emptyExpenses,
        emptyActionLabel: canEdit ? l10n.newExpense : null,
        onEmptyAction: canEdit ? _openForm : null,
        fetch: (page) => ref
            .read(warehouseRepositoryProvider)
            .expenses(page: page, branchId: branch),
        groupOf: (e) => monthKey(e.date),
        groupHeaderBuilder: (context, month) => Padding(
            padding: const EdgeInsets.fromLTRB(4, 12, 4, 8),
            child: Row(
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      l10n.monthLabel(DateTime.parse('$month-01')),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                ),
                _MonthTotal(branchId: branch, month: month),
              ],
            ),
          ),
        itemBuilder: (context, e) {
          final actions = canEdit
              ? () => showItemActions(
                    context,
                    title: e.name,
                    onEdit: () => _openForm(e),
                    onDelete: () async {
                      try {
                        await ref.read(warehouseRepositoryProvider).deleteExpense(e.id);
                        showMessage(l10n.deleted);
                        _refresh();
                      } on Object catch (err) {
                        showMessage(failureText(l10n, err), isError: true);
                      }
                    },
                  )
              : null;
          return Card(
          child: ListTile(
            // Bosish ham amallarni ochadi — bosib turishni bilmaganlar uchun.
            onTap: actions,
            onLongPress: actions,
            title: Text(e.name),
            subtitle: Text([Fmt.date(e.date), ?e.note].join(' · ')),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(Fmt.money(e.amount, e.currency), style: AppTheme.number(context, size: 17)),
                if (e.currency == Currency.usd)
                  Text('≈ ${Fmt.uzs(e.amountUzs)}', style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        );
        },
      ),
    );
  }
}

/// Oy jami (so'mda) — guruh sarlavhasida.
class _MonthTotal extends ConsumerWidget {
  const _MonthTotal({required this.branchId, required this.month});

  final int? branchId;
  final String month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = ref.watch(expenseMonthTotalProvider((branchId, month)));
    return Text(
      total.hasValue ? Fmt.uzs(total.requireValue) : '…',
      style: AppTheme.number(context),
    );
  }
}

/// Xarajat formasi: Nomi*, Summa*, Valyuta*, Sana*, Izoh.
class ExpenseForm extends ConsumerStatefulWidget {
  const ExpenseForm({super.key, required this.branchId, this.expense});

  final int branchId;
  final Expense? expense;

  @override
  ConsumerState<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends ConsumerState<ExpenseForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.expense?.name);
  late final _amount = TextEditingController(text: Fmt.editable(widget.expense?.amount));
  late final _note = TextEditingController(text: widget.expense?.note);
  late Currency _currency = widget.expense?.currency ?? Currency.uzs;
  late DateTime _date = widget.expense?.date ?? DateTime.now();

  @override
  void dispose() {
    _name.dispose();
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(warehouseRepositoryProvider);
    final input = ExpenseInput(
      branchId: widget.branchId,
      name: _name.text.trim(),
      amount: Fmt.parse(_amount.text)!,
      currency: _currency,
      date: _date,
      note: _note.text.trim().isEmpty ? null : _note.text.trim(),
    );
    await submit((key) {
      final id = widget.expense?.id;
      return id == null
          ? repo.createExpense(input, key: key)
          : repo.updateExpense(id, input, key: key);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormScaffold(
      onChanged: resetIdempotencyKey,
      formKey: _formKey,
      saveLabel: l10n.save,
      submitting: submitting,
      onSave: _save,
      children: [
        TextInput(
          controller: _name,
          label: l10n.name,
          required: true,
          serverError: serverError('name'),
          onChanged: (_) => clearServerError('name'),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: NumberInput(
                controller: _amount,
                label: l10n.amount,
                required: true,
                decimals: _currency == Currency.usd ? 2 : 0,
                serverError: serverError('amount'),
                onChanged: (_) => setState(() => clearServerError('amount')),
              ),
            ),
            const SizedBox(width: 12),
            CurrencySwitch(
              value: _currency,
              onChanged: (c) => setState(() => _currency = c),
            ),
          ],
        ),
        UzsPreview(
          amountUsd: Fmt.parse(_amount.text),
          date: _date,
          currency: _currency,
        ),
        DateInput(
          label: l10n.date,
          value: _date,
          onChanged: (d) => setState(() => _date = d),
        ),
        TextInput(controller: _note, label: l10n.note, maxLines: 2),
      ],
    );
  }
}
