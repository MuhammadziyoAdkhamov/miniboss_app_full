import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/access.dart';
import '../../core/auth/auth_controller.dart';
import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/messenger.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/item_actions.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/states.dart';
import 'batch_forms.dart';
import 'production_models.dart';
import 'production_providers.dart';
import 'production_repository.dart';

/// Partiya sahifasi: 8 ta bosqich ustma-ust, har birida bajarilgan,
/// kutayotgan va brak soni, "Bajarildi" va "Brak" tugmalari. Pastda
/// bosqich yozuvlari tarixi.
class BatchScreen extends ConsumerStatefulWidget {
  const BatchScreen({super.key, required this.batchId});

  final int batchId;

  @override
  ConsumerState<BatchScreen> createState() => _BatchScreenState();
}

class _BatchScreenState extends ConsumerState<BatchScreen> {
  void _reload() {
    ref.invalidate(batchProvider(widget.batchId));
    ref.invalidate(productionSummaryProvider);
  }

  Future<void> _work(Batch batch, BatchStage stage) async {
    final l10n = context.l10n;
    final saved = await openFormPanel<bool>(
      context,
      asSheet: true,
      title: '${l10n.stage(stage.stage)} — ${l10n.done}',
      builder: (_) => StageWorkForm(batch: batch, stage: stage),
    );
    if (saved == true) _reload();
  }

  Future<void> _defect(Batch batch, BatchStage stage) async {
    final l10n = context.l10n;
    final saved = await openFormPanel<bool>(
      context,
      asSheet: true,
      title: '${l10n.stage(stage.stage)} — ${l10n.defect}',
      builder: (_) => DefectForm(batch: batch, stage: stage),
    );
    if (saved == true) _reload();
  }

  Future<void> _overhead(Batch batch) async {
    final saved = await openFormPanel<bool>(
      context,
      asSheet: true,
      title: context.l10n.setOverhead,
      builder: (_) => OverheadForm(batch: batch),
    );
    if (saved == true) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final value = ref.watch(batchProvider(widget.batchId));
    final role = ref.watch(sessionProvider).me.role;
    final isBoss = role == Role.boss;
    // Ruxsat partiyaning o'z filiali bo'yicha: bu sahifada filial tanlash
    // yo'q, boshliq "Hammasi" da ham shu partiyaga yoza oladi; bosh
    // manager 2-/3-filial partiyasini baribir faqat ko'radi.
    final access = value.hasValue
        ? accessFor(role, Section.production, value.requireValue.branchId)
        : Access.edit;
    final canEdit = access == Access.edit;
    final title = value.hasValue ? value.requireValue.code : l10n.batch;
    return SectionScaffold(
      section: Section.production,
      title: title,
      showBranchPicker: false,
      accessOverride: access,
      body: AsyncView(
        value: value,
        onRetry: _reload,
        builder: (batch) => RefreshIndicator(
          onRefresh: () async => _reload(),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
            children: [
              _Header(batch: batch),
              if (batch.cost != null) ...[
                SectionTitle(l10n.costLabel),
                BatchCostCard(
                  cost: batch.cost!,
                  onOverhead: isBoss ? () => _overhead(batch) : null,
                ),
              ],
              SectionTitle(l10n.stages),
              for (final s in batch.stages)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _StageCard(
                    stage: s,
                    canEdit: canEdit,
                    modelChosen: batch.modelId != null,
                    onDone: () => _work(batch, s),
                    onDefect: () => _defect(batch, s),
                  ),
                ),
              SectionTitle(l10n.history),
              _History(
                batch: batch,
                canEdit: canEdit,
                onChanged: _reload,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.batch});

  final Batch batch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final closed = batch.status == BatchStatus.closed;
    final modelName = batch.modelName ?? l10n.modelNotChosen;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ModelImage(url: batch.modelImage, name: modelName, size: 64),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(modelName, style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          StatusBadge(
                            closed ? l10n.statusClosed : l10n.statusOpen,
                            color: closed ? AppTheme.success : AppTheme.warning,
                            icon: closed ? Icons.check_circle_outline : Icons.timelapse,
                          ),
                          Text(
                            Fmt.date(batch.createdAt),
                            style: const TextStyle(fontSize: 15),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(Fmt.integer(batch.cutQty), style: AppTheme.number(context, size: 24)),
                    Text(l10n.cutQtyShort, style: const TextStyle(fontSize: 14)),
                  ],
                ),
              ],
            ),
            const Divider(height: 24),
            for (final lot in batch.lots)
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  children: [
                    const Icon(Icons.inventory_2_outlined, size: 20),
                    const SizedBox(width: 8),
                    Expanded(child: Text(lot.title, style: const TextStyle(fontSize: 16))),
                    Text(Fmt.kg(lot.kg), style: AppTheme.number(context, size: 16)),
                  ],
                ),
              ),
            if (batch.note != null) ...[
              const SizedBox(height: 8),
              Text(batch.note!, style: const TextStyle(fontSize: 15)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Partiya tannarxi: 1 dona = mato + bo'limlar + qo'shimcha xarajat,
/// bosqichlar haqi va ishlab chiqarilgan / sotilgan / ombordagi dona.
/// Statistikadagi "Tannarx" ro'yxatida ham ishlatiladi.
class BatchCostCard extends StatelessWidget {
  const BatchCostCard({super.key, required this.cost, this.onOverhead});

  final BatchCost cost;

  /// `null` bo'lsa "Qo'shimcha xarajat" tugmasi ko'rinmaydi.
  final VoidCallback? onOverhead;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    Widget line(String label, double value, {bool bold = false}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: bold ? FontWeight.w700 : FontWeight.normal,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  Fmt.uzs(value),
                  textAlign: TextAlign.end,
                  style: AppTheme.number(context, size: bold ? 18 : 16),
                ),
              ),
            ],
          ),
        );
    final stages = [for (final s in cost.stages) if (s.amount > 0) s];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Wrap: tor ekranda tugma tannarx ostiga tushadi.
            Wrap(
              spacing: 16,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.end,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.unitCost, style: const TextStyle(fontSize: 15)),
                    Text(
                      Fmt.uzs(cost.unitCost),
                      style: AppTheme.number(context, size: 26, color: scheme.primary),
                    ),
                  ],
                ),
                if (onOverhead != null)
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 48)),
                    onPressed: onOverhead,
                    icon: const Icon(Icons.add_card_outlined),
                    label: Text(l10n.setOverhead),
                  ),
              ],
            ),
            const Divider(height: 24),
            Text(l10n.perUnitNote, style: TextStyle(fontSize: 14, color: scheme.outline)),
            line(l10n.materialUnit, cost.materialUnit),
            line(l10n.wagesUnit, cost.wagesUnit),
            line(l10n.productionUnit, cost.productionUnit, bold: true),
            line(l10n.overheadUnit, cost.overheadUnit),
            const Divider(height: 24),
            line(l10n.materialTotal, cost.materialTotal),
            if (stages.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(l10n.wagesByStage, style: Theme.of(context).textTheme.titleSmall),
              for (final s in stages)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          '${l10n.stage(s.stage)} · ${Fmt.pcs(s.qty)}',
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        flex: 2,
                        child: Text(
                          '${Fmt.uzs(s.amount)} (${Fmt.integer(s.unit)} / ${l10n.pcsUnit})',
                          textAlign: TextAlign.end,
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
            const Divider(height: 24),
            Row(
              children: [
                _Number(label: l10n.producedShort, value: cost.producedQty, color: AppTheme.success),
                _Number(label: l10n.soldShort, value: cost.soldQty, color: scheme.primary),
                _Number(label: l10n.inStockShort, value: cost.availableQty, color: AppTheme.warning),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StageCard extends StatelessWidget {
  const _StageCard({
    required this.stage,
    required this.canEdit,
    required this.modelChosen,
    required this.onDone,
    required this.onDefect,
  });

  final BatchStage stage;
  final bool canEdit;
  final bool modelChosen;
  final VoidCallback onDone;
  final VoidCallback onDefect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final isCutting = stage.stage == Stage.bichuv;
    final index = Stage.values.indexOf(stage.stage) + 1;

    if (!stage.enabled) {
      return Card(
        color: scheme.surfaceContainerHighest,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: scheme.outlineVariant,
            child: Text('$index'),
          ),
          title: Text(
            l10n.stage(stage.stage),
            style: TextStyle(color: scheme.outline),
          ),
          subtitle: Text(l10n.stageSkipped, style: TextStyle(color: scheme.outline)),
        ),
      );
    }

    final canDone = canEdit && (isCutting || (modelChosen && stage.waiting > 0));
    final canDefect = canEdit && !isCutting && stage.waiting > 0;
    final numbers = Row(
      children: [
        _Number(label: l10n.doneCount, value: stage.done, color: AppTheme.success),
        if (!isCutting)
          _Number(label: l10n.waiting, value: stage.waiting, color: AppTheme.warning),
        if (!isCutting)
          _Number(label: l10n.defect, value: stage.defect, color: scheme.error),
      ],
    );
    final buttons = canEdit
        ? Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size(140, 48)),
                onPressed: canDone ? onDone : null,
                icon: const Icon(Icons.check),
                label: Text(l10n.done),
              ),
              if (!isCutting)
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(110, 48),
                    foregroundColor: scheme.error,
                  ),
                  onPressed: canDefect ? onDefect : null,
                  icon: const Icon(Icons.report_gmailerrorred),
                  label: Text(l10n.defect),
                ),
            ],
          )
        : null;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: LayoutBuilder(
          builder: (context, c) {
            final title = Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: stage.waiting > 0
                      ? AppTheme.warning.withValues(alpha: 0.2)
                      : scheme.primaryContainer,
                  child: Text('$index', style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 12),
                Text(l10n.stage(stage.stage), style: Theme.of(context).textTheme.titleMedium),
              ],
            );
            if (c.maxWidth >= 640) {
              return Row(
                children: [
                  SizedBox(width: 200, child: title),
                  Expanded(child: numbers),
                  ?buttons,
                ],
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                title,
                const SizedBox(height: 8),
                numbers,
                if (buttons != null) ...[const SizedBox(height: 8), buttons],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Number extends StatelessWidget {
  const _Number({required this.label, required this.value, required this.color});

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Semantics(
        label: '$label: $value',
        excludeSemantics: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 14)),
            Text(
              Fmt.integer(value),
              style: AppTheme.number(context, color: value == 0 ? null : color, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

/// Bosqich yozuvlari tarixi. Bosib turib tahrirlash yoki o'chirish
/// (brakni faqat o'chirish mumkin).
class _History extends ConsumerWidget {
  const _History({
    required this.batch,
    required this.canEdit,
    required this.onChanged,
  });

  final Batch batch;
  final bool canEdit;
  final VoidCallback onChanged;

  Future<void> _actions(BuildContext context, WidgetRef ref, StageRecord r) async {
    final l10n = context.l10n;
    final title = '${l10n.stage(r.stage)} · ${r.workerName ?? l10n.defect} · ${Fmt.pcs(r.qty)}';
    await showItemActions(
      context,
      title: title,
      onEdit: r.isDefect
          ? null
          : () async {
              final saved = await openFormPanel<bool>(
                context,
                asSheet: true,
                title: l10n.editRecord,
                builder: (_) => RecordEditForm(
                  record: r,
                  stage: batch.stageOf(r.stage),
                ),
              );
              if (saved == true) onChanged();
            },
      onDelete: () async {
        try {
          await ref.read(productionRepositoryProvider).deleteRecord(r);
          showMessage(l10n.deleted);
          onChanged();
        } on Object catch (e) {
          showMessage(failureText(l10n, e), isError: true);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    if (batch.records.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Text(l10n.noRecordsYet, style: const TextStyle(fontSize: 16)),
      );
    }
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Column(
        children: [
          for (final r in batch.records) ...[
            ListTile(
              onTap: canEdit ? () => _actions(context, ref, r) : null,
              onLongPress: canEdit ? () => _actions(context, ref, r) : null,
              leading: Icon(
                r.isDefect ? Icons.report_gmailerrorred : Icons.check_circle_outline,
                color: r.isDefect ? scheme.error : AppTheme.success,
              ),
              title: Text(
                '${l10n.stage(r.stage)} · ${r.isDefect ? l10n.defect : (r.workerName ?? '—')}',
              ),
              subtitle: Text(
                [
                  Fmt.date(r.date),
                  if (!r.isDefect && r.rate > 0)
                    '${Fmt.integer(r.qty)} × ${Fmt.integer(r.rate)} = ${Fmt.uzs(r.amount)}',
                  if (r.note != null) r.note!,
                ].join(' · '),
              ),
              trailing: Text(
                Fmt.pcs(r.qty),
                style: AppTheme.number(context, size: 17),
              ),
            ),
            const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}
