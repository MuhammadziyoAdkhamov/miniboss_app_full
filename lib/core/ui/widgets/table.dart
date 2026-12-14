import 'package:flutter/material.dart';

import '../theme.dart';

/// Jadval ustuni: sarlavha va kenglik ulushi.
class ColSpec {
  const ColSpec(this.label, {this.flex = 2, this.numeric = false});

  final String label;
  final int flex;

  /// Raqam ustuni o'ngga tekislanadi.
  final bool numeric;
}

/// Keng ekrandagi jadval sarlavhasi.
class TableHeader extends StatelessWidget {
  const TableHeader({super.key, required this.columns, this.leadingWidth = 0});

  final List<ColSpec> columns;

  /// Qatorlarda rasm bo'lsa, sarlavha ham shuncha suriladi.
  final double leadingWidth;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        );
    return Container(
      padding: const EdgeInsets.fromLTRB(28, 10, 28, 10),
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Row(
        children: [
          if (leadingWidth > 0) SizedBox(width: leadingWidth),
          for (final c in columns)
            Expanded(
              flex: c.flex,
              child: Text(
                c.label,
                style: style,
                textAlign: c.numeric ? TextAlign.end : TextAlign.start,
              ),
            ),
        ],
      ),
    );
  }
}

/// Keng ekrandagi jadval qatori. Bosish va bosib turish qo'llanadi.
class TableRowTile extends StatelessWidget {
  const TableRowTile({
    super.key,
    required this.columns,
    required this.cells,
    this.leading,
    this.onTap,
    this.onLongPress,
    this.semanticLabel,
  });

  final List<ColSpec> columns;
  final List<Widget> cells;
  final Widget? leading;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    assert(cells.length == columns.length, 'Ustunlar soni mos emas');
    return Semantics(
      label: semanticLabel,
      button: onTap != null,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          onLongPress: onLongPress,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  if (leading != null) ...[leading!, const SizedBox(width: 12)],
                  for (var i = 0; i < cells.length; i++)
                    Expanded(
                      flex: columns[i].flex,
                      child: Align(
                        alignment: columns[i].numeric
                            ? AlignmentDirectional.centerEnd
                            : AlignmentDirectional.centerStart,
                        child: cells[i],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Jadval katagidagi raqam.
class NumCell extends StatelessWidget {
  const NumCell(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTheme.number(context, color: color, size: 17),
      textAlign: TextAlign.end,
    );
  }
}

/// Oddiy matnli katak.
class TextCell extends StatelessWidget {
  const TextCell(this.text, {super.key, this.bold = false, this.muted = false});

  final String text;
  final bool bold;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 16,
        fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
        color: muted ? Theme.of(context).colorScheme.onSurfaceVariant : null,
      ),
    );
  }
}
