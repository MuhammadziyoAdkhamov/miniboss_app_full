import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import 'common.dart';

/// Amallar oynasidagi qo'shimcha amal.
class ItemAction {
  const ItemAction({
    required this.label,
    required this.icon,
    required this.onTap,
    this.destructive = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool destructive;
}

/// Qator amallari (bosish yoki bosib turish): "Tahrirlash", "O'chirish"
/// va qo'shimchalar — iOS "action sheet" ko'rinishida. O'chirishdan oldin
/// tasdiqlash oynasi chiqadi, unda nima o'chirilishi yoziladi.
Future<void> showItemActions(
  BuildContext context, {
  required String title,
  VoidCallback? onEdit,
  Future<void> Function()? onDelete,
  String? deleteLabel,
  List<ItemAction> extra = const [],
}) async {
  final l10n = context.l10n;
  final rows = <(String, IconData, Color, bool, String)>[
    if (onEdit != null) ('edit', Icons.edit_rounded, AppColors.primary, false, l10n.edit),
    for (var i = 0; i < extra.length; i++)
      (
        'extra$i',
        extra[i].icon,
        extra[i].destructive ? AppColors.danger : AppColors.primary,
        extra[i].destructive,
        extra[i].label,
      ),
    if (onDelete != null)
      ('delete', Icons.delete_rounded, AppColors.danger, true, deleteLabel ?? l10n.delete),
  ];
  final choice = await showModalBottomSheet<String>(
    context: context,
    useRootNavigator: true,
    backgroundColor: AppColors.background,
    builder: (sheetContext) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
              child: Text(
                title,
                style: Theme.of(sheetContext).textTheme.titleMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Card(
              child: Column(
                children: [
                  for (final (i, r) in rows.indexed) ...[
                    if (i > 0) const Divider(indent: 68),
                    ListTile(
                      minTileHeight: 60,
                      leading: IconBadge(r.$2, color: r.$3, size: 38),
                      title: Text(
                        r.$5,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: r.$4 ? AppColors.danger : AppColors.ink,
                        ),
                      ),
                      onTap: () => Navigator.pop(sheetContext, r.$1),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 56,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(sheetContext),
                child: Text(l10n.cancel, style: const TextStyle(fontSize: 17)),
              ),
            ),
          ],
        ),
      ),
    ),
  );
  if (!context.mounted || choice == null) return;
  if (choice == 'edit') {
    onEdit?.call();
  } else if (choice == 'delete' && onDelete != null) {
    final ok = await confirmDialog(
      context,
      title: deleteLabel ?? l10n.delete,
      message: l10n.confirmDeleteMessage(title),
      confirmLabel: deleteLabel ?? l10n.delete,
      destructive: true,
    );
    if (ok) await onDelete();
  } else if (choice.startsWith('extra')) {
    extra[int.parse(choice.substring(5))].onTap();
  }
}

/// Tasdiqlash oynasi. `true` — tasdiqlandi.
Future<bool> confirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  bool destructive = false,
}) async {
  final l10n = context.l10n;
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: destructive
          ? const Center(
              child: IconBadge(Icons.delete_rounded, color: AppColors.danger, size: 56),
            )
          : null,
      title: Text(title, textAlign: TextAlign.center),
      content: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 17, color: AppColors.ink2),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      actions: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
                onPressed: () => Navigator.pop(dialogContext, false),
                child: Text(l10n.cancel),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size(0, 52),
                  backgroundColor: destructive ? AppColors.danger : null,
                ),
                onPressed: () => Navigator.pop(dialogContext, true),
                child: Text(confirmLabel),
              ),
            ),
          ],
        ),
      ],
    ),
  );
  return result ?? false;
}
