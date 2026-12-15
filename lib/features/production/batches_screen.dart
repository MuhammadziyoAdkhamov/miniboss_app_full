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
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/item_actions.dart';
import '../../core/ui/widgets/paged_list.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/table.dart';
import 'batch_forms.dart';
import 'production_models.dart';
import 'production_providers.dart';
import 'production_repository.dart';
import 'widgets/stage_strip.dart';

/// 7. Ishlab chiqarish — partiyalar ro'yxati. Managerlar uchun bosh ekran:
/// tepada ochiq partiyalar, bosqichlarda kutayotgan dona va bugungi ish.
class BatchesScreen extends ConsumerStatefulWidget {
  const BatchesScreen({super.key});

  @override
  ConsumerState<BatchesScreen> createState() => _BatchesScreenState();
}

class _BatchesScreenState extends ConsumerState<BatchesScreen> {
  final _controller = PagedController();
  BatchStatus _status = BatchStatus.open;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _refresh() {
    _controller.refresh();
    ref.invalidate(productionSummaryProvider);
    ref.invalidate(batchProvider);
  }

  Future<void> _create() async {
    final branch = ref.read(selectedBranchProvider);
    if (branch == null) return;
    final l10n = context.l10n;
    final created = await openFormPanel<Batch>(
      context,
      title: l10n.newBatch,
      builder: (_) => NewBatchForm(branchId: branch),
    );
    if (created == null || !mounted) return;
    _refresh();
    unawaited(context.push('/production/${created.id}'));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final branch = ref.watch(selectedBranchProvider);
    final access = ref.watch(accessProvider(Section.production));
    final wide = Breakpoints.isWide(context);
    final columns = [
      ColSpec(l10n.batchCode, flex: 2),
      ColSpec(l10n.model, flex: 4),
      ColSpec(l10n.cutQty, flex: 3, numeric: true),
      ColSpec(l10n.stagesWaiting, flex: 8),
    ];
    return SectionScaffold(
      section: Section.production,
      title: l10n.navProduction,
      onAdd: _create,
      addLabel: l10n.newBatch,
      body: Column(
        children: [
          _DashboardStrip(branchId: branch),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
            child: SizedBox(
              width: double.infinity,
              child: SegmentedButton<BatchStatus>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: BatchStatus.open, label: Text(l10n.statusOpen)),
                  ButtonSegment(value: BatchStatus.closed, label: Text(l10n.statusClosed)),
                ],
                selected: {_status},
                onSelectionChanged: (s) => setState(() => _status = s.first),
              ),
            ),
          ),
          Expanded(
            child: PagedListView<Batch>(
              controller: _controller,
              filterKey: (branch, _status),
              header: wide ? TableHeader(columns: columns, leadingWidth: 52) : null,
              emptyText: l10n.emptyBatches,
              emptyActionLabel: access == Access.edit ? l10n.newBatch : null,
              onEmptyAction: access == Access.edit ? _create : null,
              fetch: (page) => ref.read(productionRepositoryProvider).batches(
                    page: page,
                    branchId: branch,
                    status: _status,
                  ),
              itemBuilder: (context, b) => _BatchTile(
                batch: b,
                wide: wide,
                columns: columns,
                canEdit: access == Access.edit,
                onChanged: _refresh,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BatchTile extends ConsumerWidget {
  const _BatchTile({
    required this.batch,
    required this.wide,
    required this.columns,
    required this.canEdit,
    required this.onChanged,
  });

  final Batch batch;
  final bool wide;
  final List<ColSpec> columns;
  final bool canEdit;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final modelName = batch.modelName ?? l10n.modelNotChosen;
    // Ro'yxatda bosqichlar kelmaydi — har partiya tafsiloti alohida olinadi.
    final detail = ref.watch(batchProvider(batch.id));
    final stages = detail.hasValue ? detail.requireValue.stages : const <BatchStage>[];
    void open() => context.push('/production/${batch.id}');
    final onLongPress = canEdit ? () => _actions(context, ref) : null;
    if (wide) {
      return TableRowTile(
        columns: columns,
        semanticLabel: '${batch.code}, $modelName',
        leading: ModelImage(url: batch.modelImage, name: modelName, size: 40),
        onTap: open,
        onLongPress: onLongPress,
        cells: [
          TextCell(batch.code, bold: true),
          TextCell(modelName, muted: batch.modelName == null),
          NumCell(Fmt.integer(batch.cutQty)),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 16),
            child: detail.hasValue
                ? BatchProgress(stages: stages, cutQty: batch.cutQty)
                : const LinearProgressIndicator(minHeight: 8),
          ),
        ],
      );
    }
    return Card(
      child: InkWell(
        onTap: open,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ModelImage(url: batch.modelImage, name: modelName, size: 52),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          modelName,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2,
                            color: batch.modelName == null ? AppColors.ink2 : AppColors.ink,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${batch.code} · ${Fmt.date(batch.createdAt)}',
                          style: const TextStyle(fontSize: 16, color: AppColors.ink2),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(Fmt.integer(batch.cutQty), style: AppTheme.number(context, size: 20)),
                      Text(l10n.cutQtyShort, style: const TextStyle(fontSize: 16, color: AppColors.ink2)),
                    ],
                  ),
                  const SizedBox(width: 2),
                  const Icon(Icons.chevron_right_rounded, color: AppColors.ink3),
                ],
              ),
              const SizedBox(height: 14),
              if (detail.hasValue)
                BatchProgress(stages: stages, cutQty: batch.cutQty)
              else
                const LinearProgressIndicator(minHeight: 8),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _actions(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    await showItemActions(
      context,
      title: batch.code,
      onEdit: () async {
        final saved = await openFormPanel<bool>(
          context,
          title: '${l10n.edit}: ${batch.code}',
          builder: (_) => BatchNoteForm(batch: batch),
        );
        if (saved == true) onChanged();
      },
      onDelete: () async {
        try {
          await ref.read(productionRepositoryProvider).delete(batch.id);
          ref.invalidate(batchProvider(batch.id));
          showMessage(l10n.deleted);
          onChanged();
        } on Object catch (e) {
          showMessage(failureText(l10n, e), isError: true);
        }
      },
    );
  }
}

/// Managerning bosh ko'rsatkichlari.
class _DashboardStrip extends ConsumerWidget {
  const _DashboardStrip({required this.branchId});

  final int? branchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    if (auth is! SignedIn || auth.me.role == Role.boss) return const SizedBox.shrink();
    final l10n = context.l10n;
    final value = ref.watch(productionSummaryProvider(branchId));
    final d = value.hasValue ? value.requireValue : null;
    String show(int? v) => d == null ? '…' : Fmt.integer(v ?? 0);
    // Bitta ixcham kartochka: ro'yxat uchun joy qoladi.
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: MetricStrip(
        items: [
          Metric(
            label: l10n.openBatches,
            value: show(d?.openBatches),
            icon: Icons.layers_rounded,
            color: AppColors.primary,
          ),
          Metric(
            label: l10n.waitingInStages,
            value: show(d?.waitingQty),
            icon: Icons.hourglass_top_rounded,
            color: AppTheme.warning,
          ),
          Metric(
            label: l10n.todayDone,
            value: show(d?.todayDoneQty),
            icon: Icons.task_alt_rounded,
            color: AppTheme.success,
          ),
        ],
      ),
    );
  }
}
