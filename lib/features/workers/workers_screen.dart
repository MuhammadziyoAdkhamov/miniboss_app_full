import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/access.dart';
import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/messenger.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/item_actions.dart';
import '../../core/ui/widgets/paged_list.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/states.dart';
import '../../core/ui/widgets/table.dart';
import 'worker_models.dart';
import 'workers_repository.dart';

/// 5. Hodimlar: 8 ta lavozim bo'yicha filtr chiplari, "Faol"/"Bo'shagan".
/// Hodim o'chirilmaydi — "Ishdan bo'shatish" tugmasi bor.
class WorkersScreen extends ConsumerStatefulWidget {
  const WorkersScreen({super.key});

  @override
  ConsumerState<WorkersScreen> createState() => _WorkersScreenState();
}

class _WorkersScreenState extends ConsumerState<WorkersScreen> {
  final _controller = PagedController();
  Position? _position;
  WorkerStatus _status = WorkerStatus.active;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openForm([Worker? worker]) async {
    final branch = ref.read(selectedBranchProvider);
    if (branch == null && worker == null) return;
    final l10n = context.l10n;
    final saved = await openFormPanel<bool>(
      context,
      title: worker == null ? l10n.newWorker : worker.fullName,
      builder: (_) => WorkerForm(branchId: worker?.branchId ?? branch!, worker: worker),
    );
    if (saved == true) _controller.refresh();
  }

  Future<void> _openCard(Worker worker, bool canEdit) async {
    final changed = await openFormPanel<bool>(
      context,
      title: worker.fullName,
      builder: (_) => WorkerCard(worker: worker, canEdit: canEdit),
    );
    if (changed == true) _controller.refresh();
  }

  Future<void> _dismiss(Worker w) async {
    final l10n = context.l10n;
    final ok = await confirmDialog(
      context,
      title: l10n.dismiss,
      message: l10n.confirmDismiss(w.fullName),
      confirmLabel: l10n.dismiss,
      destructive: true,
    );
    if (!ok) return;
    try {
      await ref.read(workersRepositoryProvider).dismiss(w.id);
      showMessage(l10n.saved);
      _controller.refresh();
    } on Object catch (e) {
      showMessage(failureText(l10n, e), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final branch = ref.watch(selectedBranchProvider);
    final canEdit = ref.watch(accessProvider(Section.workers)) == Access.edit;
    final wide = Breakpoints.isWide(context);
    final columns = [
      ColSpec(l10n.fullName, flex: 4),
      ColSpec(l10n.positionLabel, flex: 3),
      ColSpec(l10n.phone, flex: 3),
      ColSpec(l10n.hiredAt, flex: 2),
    ];
    return SectionScaffold(
      section: Section.workers,
      title: l10n.navWorkers,
      onAdd: _openForm,
      addLabel: l10n.newWorker,
      body: Column(
        children: [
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
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 4),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: SegmentedButton<WorkerStatus>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: WorkerStatus.active, label: Text(l10n.statusActive)),
                  ButtonSegment(value: WorkerStatus.dismissed, label: Text(l10n.statusDismissed)),
                ],
                selected: {_status},
                onSelectionChanged: (s) => setState(() => _status = s.first),
              ),
            ),
          ),
          Expanded(
            child: PagedListView<Worker>(
              controller: _controller,
              filterKey: (branch, _position, _status),
              header: wide ? TableHeader(columns: columns) : null,
              emptyText: l10n.emptyWorkers,
              emptyActionLabel: canEdit ? l10n.newWorker : null,
              onEmptyAction: canEdit ? _openForm : null,
              fetch: (page) => ref.read(workersRepositoryProvider).list(
                    page: page,
                    branchId: branch,
                    position: _position,
                    status: _status,
                  ),
              itemBuilder: (context, w) {
                void onLong() => showItemActions(
                      context,
                      title: w.fullName,
                      onEdit: () => _openForm(w),
                      extra: [
                        if (w.isActive)
                          ItemAction(
                            label: l10n.dismiss,
                            icon: Icons.person_remove_outlined,
                            destructive: true,
                            onTap: () => _dismiss(w),
                          ),
                      ],
                    );
                if (wide) {
                  return TableRowTile(
                    columns: columns,
                    semanticLabel: w.fullName,
                    onTap: () => _openCard(w, canEdit),
                    onLongPress: canEdit ? onLong : null,
                    cells: [
                      TextCell(w.fullName, bold: true),
                      TextCell(l10n.position(w.position)),
                      TextCell(w.phone ?? '—', muted: w.phone == null),
                      TextCell(w.hiredAt == null ? '—' : Fmt.date(w.hiredAt!)),
                    ],
                  );
                }
                return Card(
                  child: ListTile(
                    onTap: () => _openCard(w, canEdit),
                    onLongPress: canEdit ? onLong : null,
                    leading: CircleAvatar(child: Text(w.fullName.characters.first)),
                    title: Text(w.fullName),
                    subtitle: Text(
                      [l10n.position(w.position), ?w.phone].join(' · '),
                    ),
                    trailing: w.isActive
                        ? null
                        : StatusBadge(l10n.statusDismissed, color: Theme.of(context).colorScheme.outline),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// Hodim formasi: F.I.Sh.*, Telefon, Lavozim* (8 tadan biri), Ishga kirgan sana.
class WorkerForm extends ConsumerStatefulWidget {
  const WorkerForm({super.key, required this.branchId, this.worker});

  final int branchId;
  final Worker? worker;

  @override
  ConsumerState<WorkerForm> createState() => _WorkerFormState();
}

class _WorkerFormState extends ConsumerState<WorkerForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.worker?.fullName);
  late final _phone = TextEditingController(text: widget.worker?.phone);
  late Position? _position = widget.worker?.position;
  late DateTime? _hired = widget.worker?.hiredAt ?? DateTime.now();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(workersRepositoryProvider);
    final input = WorkerInput(
      branchId: widget.branchId,
      fullName: _name.text.trim(),
      phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
      position: _position!,
      hiredAt: _hired,
    );
    await submit((key) {
      final id = widget.worker?.id;
      return id == null ? repo.create(input, key: key) : repo.update(id, input, key: key);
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
          label: l10n.fullName,
          required: true,
          serverError: serverError('full_name'),
          onChanged: (_) => clearServerError('full_name'),
        ),
        TextInput(
          controller: _phone,
          label: l10n.phone,
          keyboardType: TextInputType.phone,
        ),
        PickerField<Position>(
          label: l10n.positionLabel,
          value: _position,
          items: Position.values,
          itemLabel: l10n.position,
          searchable: false,
          serverError: serverError('position'),
          onChanged: (p) => setState(() => _position = p),
        ),
        DateInput(
          label: l10n.hiredAt,
          value: _hired,
          required: false,
          onChanged: (d) => setState(() => _hired = d),
        ),
      ],
    );
  }
}

final _summaryProvider = FutureProvider.autoDispose.family<WorkerMonthSummary, int>(
  (ref, id) => ref.watch(workersRepositoryProvider).summary(id, DateTime.now()),
);

/// Hodim kartasi: shu oy uchun dona, ish haqi, avans, qoldiq.
class WorkerCard extends ConsumerWidget {
  const WorkerCard({super.key, required this.worker, required this.canEdit});

  final Worker worker;
  final bool canEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final summary = ref.watch(_summaryProvider(worker.id));
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          [l10n.position(worker.position), ?worker.phone].join(' · '),
          style: const TextStyle(fontSize: 17),
        ),
        if (worker.hiredAt != null)
          Text(
            '${l10n.hiredAt}: ${Fmt.date(worker.hiredAt!)}',
            style: const TextStyle(fontSize: 16),
          ),
        const SizedBox(height: 16),
        Text(
          l10n.thisMonth(l10n.monthLabel(DateTime.now())),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        AsyncView(
          value: summary,
          onRetry: () => ref.invalidate(_summaryProvider(worker.id)),
          builder: (s) => CardGrid(
            children: [
              StatCard(label: l10n.qty, value: Fmt.integer(s.qty)),
              StatCard(label: l10n.earned, value: Fmt.uzs(s.earned)),
              StatCard(label: l10n.advance, value: Fmt.uzs(s.advance)),
              StatCard(
                label: l10n.balance,
                value: Fmt.uzs(s.balance),
                valueColor: s.balance < 0 ? AppTheme.danger : null,
              ),
            ],
          ),
        ),
        if (canEdit && worker.isActive) ...[
          const SizedBox(height: 24),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: () async {
              final ok = await confirmDialog(
                context,
                title: l10n.dismiss,
                message: l10n.confirmDismiss(worker.fullName),
                confirmLabel: l10n.dismiss,
                destructive: true,
              );
              if (!ok) return;
              try {
                await ref.read(workersRepositoryProvider).dismiss(worker.id);
                showMessage(l10n.saved);
                if (context.mounted) Navigator.of(context).pop(true);
              } on Object catch (e) {
                showMessage(failureText(l10n, e), isError: true);
              }
            },
            icon: const Icon(Icons.person_remove_outlined),
            label: Text(l10n.dismiss),
          ),
        ],
      ],
    );
  }
}
