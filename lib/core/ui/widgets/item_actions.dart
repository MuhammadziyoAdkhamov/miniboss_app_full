import 'package:flutter/material.dart';

import '../l10n.dart';

/// Bosib turish menyusidagi qo'shimcha amal.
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

/// Bosib turish (long press) menyusi: "Tahrirlash" va "O'chirish".
/// O'chirishdan oldin tasdiqlash oynasi chiqadi, unda nima o'chirilishi
/// yoziladi.
Future<void> showItemActions(
  BuildContext context, {
  required String title,
  VoidCallback? onEdit,
  Future<void> Function()? onDelete,
  String? deleteLabel,
  List<ItemAction> extra = const [],
}) async {
  final l10n = context.l10n;
  final error = Theme.of(context).colorScheme.error;
  final choice = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Text(
              title,
              style: Theme.of(sheetContext).textTheme.titleMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (onEdit != null)
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: Text(l10n.edit),
              onTap: () => Navigator.pop(sheetContext, 'edit'),
            ),
          for (var i = 0; i < extra.length; i++)
            ListTile(
              leading: Icon(
                extra[i].icon,
                color: extra[i].destructive ? error : null,
              ),
              title: Text(
                extra[i].label,
                style: TextStyle(color: extra[i].destructive ? error : null),
              ),
              onTap: () => Navigator.pop(sheetContext, 'extra$i'),
            ),
          if (onDelete != null)
            ListTile(
              leading: Icon(Icons.delete_outline, color: error),
              title: Text(
                deleteLabel ?? l10n.delete,
                style: TextStyle(color: error),
              ),
              onTap: () => Navigator.pop(sheetContext, 'delete'),
            ),
          const SizedBox(height: 8),
        ],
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
      title: Text(title),
      content: Text(message, style: const TextStyle(fontSize: 17)),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: destructive
              ? FilledButton.styleFrom(
                  backgroundColor: Theme.of(dialogContext).colorScheme.error,
                  minimumSize: const Size(64, 48),
                )
              : FilledButton.styleFrom(minimumSize: const Size(64, 48)),
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}
