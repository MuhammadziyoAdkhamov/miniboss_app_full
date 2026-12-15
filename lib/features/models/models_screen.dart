import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/access.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/messenger.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/item_actions.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/states.dart';
import 'garment_models.dart';
import 'model_form.dart';
import 'models_repository.dart';

/// Barcha modellar (ko'p emas — bir yo'la yuklanadi).
final modelsListProvider = FutureProvider.autoDispose<List<GarmentModel>>(
  (ref) async =>
      (await ref.watch(modelsRepositoryProvider).list(page: 1, limit: 500)).items,
);

/// 6. Modellar: telefonda ro'yxat, planshet va web'da katak (grid).
class ModelsScreen extends ConsumerWidget {
  const ModelsScreen({super.key});

  Future<void> _open(BuildContext context, WidgetRef ref, GarmentModel? model) async {
    final l10n = context.l10n;
    final canEdit = ref.read(accessProvider(Section.models)) == Access.edit;
    final saved = await openFormPanel<bool>(
      context,
      title: model == null ? l10n.newModel : model.name,
      builder: (_) => ModelForm(model: model, readOnly: !canEdit),
    );
    if (saved == true) ref.invalidate(modelsListProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final value = ref.watch(modelsListProvider);
    final canEdit = ref.watch(accessProvider(Section.models)) == Access.edit;
    return SectionScaffold(
      section: Section.models,
      title: l10n.navModels,
      onAdd: () => _open(context, ref, null),
      addLabel: l10n.newModel,
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(modelsListProvider),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(
          text: l10n.emptyModels,
          actionLabel: canEdit ? l10n.newModel : null,
          onAction: canEdit ? () => _open(context, ref, null) : null,
        ),
        builder: (models) => RefreshIndicator(
          onRefresh: () => ref.refresh(modelsListProvider.future),
          child: LayoutBuilder(
            builder: (context, c) {
              Widget tile(GarmentModel m, {required bool grid}) => _ModelTile(
                    model: m,
                    grid: grid,
                    onTap: () => _open(context, ref, m),
                    onLongPress: canEdit ? () => _actions(context, ref, m) : null,
                  );
              if (c.maxWidth < Breakpoints.compact) {
                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 96),
                  itemCount: models.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (_, i) => tile(models[i], grid: false),
                );
              }
              return GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 260,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.78,
                ),
                itemCount: models.length,
                itemBuilder: (_, i) => tile(models[i], grid: true),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _actions(BuildContext context, WidgetRef ref, GarmentModel m) async {
    final l10n = context.l10n;
    final repo = ref.read(modelsRepositoryProvider);
    Future<void> setActive(bool active) async {
      try {
        await repo.setActive(m.id, active: active);
        showMessage(l10n.saved);
        ref.invalidate(modelsListProvider);
      } on Object catch (e) {
        showMessage(failureText(l10n, e), isError: true);
      }
    }

    await showItemActions(
      context,
      title: m.title,
      onEdit: () => _open(context, ref, m),
      extra: [
        ItemAction(
          label: m.isActive ? l10n.makeInactive : l10n.makeActive,
          icon: m.isActive ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          onTap: () => setActive(!m.isActive),
        ),
      ],
      onDelete: () async {
        try {
          final deactivated = await repo.delete(m.id);
          showMessage(deactivated ? l10n.modelDeactivatedInstead : l10n.deleted);
          ref.invalidate(modelsListProvider);
        } on Object catch (e) {
          showMessage(failureText(l10n, e), isError: true);
        }
      },
    );
  }
}

class _ModelTile extends StatelessWidget {
  const _ModelTile({
    required this.model,
    required this.grid,
    required this.onTap,
    required this.onLongPress,
  });

  final GarmentModel model;
  final bool grid;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final inactive = !model.isActive
        ? StatusBadge(l10n.inactive, color: scheme.outline)
        : null;
    final rate = Text(
      l10n.perPieceRate(Fmt.uzs(model.totalRate)),
      style: TextStyle(fontSize: 16, color: scheme.onSurfaceVariant),
    );
    if (grid) {
      return Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          onLongPress: onLongPress,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: LayoutBuilder(
                  builder: (_, c) => ModelImage(
                    url: model.imageUrl,
                    name: model.name,
                    size: c.maxWidth,
                    radius: 0,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      model.title,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    rate,
                    if (inactive != null) ...[const SizedBox(height: 4), inactive],
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        onTap: onTap,
        onLongPress: onLongPress,
        leading: ModelImage(url: model.imageUrl, name: model.name, size: 56),
        title: Text(model.title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (model.parts.isNotEmpty) Text(model.parts.join(', ')),
            rate,
          ],
        ),
        trailing: inactive,
      ),
    );
  }
}
