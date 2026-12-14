import 'package:flutter/material.dart';

import '../../../core/domain/enums.dart';
import '../../../core/ui/l10n.dart';
import '../../../core/ui/theme.dart';
import '../production_models.dart';

/// 8 katakli kichik progress: har katakda shu bosqichda kutayotgan dona.
/// O'chirilgan bosqich kulrang, chiziqcha bilan.
class StageStrip extends StatelessWidget {
  const StageStrip({super.key, required this.stages, this.cellHeight = 40});

  final List<BatchStage> stages;
  final double cellHeight;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final byStage = {for (final s in stages) s.stage: s};
    final label = [
      for (final st in Stage.values)
        if (byStage[st]?.enabled ?? true)
          '${l10n.stage(st)}: ${byStage[st]?.waiting ?? 0}',
    ].join(', ');
    return Semantics(
      label: '${l10n.waiting}: $label',
      excludeSemantics: true,
      child: Row(
        children: [
          for (final st in Stage.values)
            Expanded(
              child: _Cell(
                stage: st,
                data: byStage[st],
                height: cellHeight,
                scheme: scheme,
              ),
            ),
        ],
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({
    required this.stage,
    required this.data,
    required this.height,
    required this.scheme,
  });

  final Stage stage;
  final BatchStage? data;
  final double height;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final enabled = data?.enabled ?? true;
    final waiting = data?.waiting ?? 0;
    final done = data?.done ?? 0;
    final Color bg;
    final Color fg;
    final String text;
    if (!enabled) {
      bg = scheme.surfaceContainerHighest;
      fg = scheme.outline;
      text = '–';
    } else if (stage == Stage.bichuv) {
      bg = done > 0 ? AppTheme.success.withValues(alpha: 0.15) : scheme.surfaceContainerHigh;
      fg = done > 0 ? AppTheme.success : scheme.onSurfaceVariant;
      text = done > 0 ? '✓' : '0';
    } else if (waiting > 0) {
      bg = AppTheme.warning.withValues(alpha: 0.18);
      fg = AppTheme.warning;
      text = '$waiting';
    } else if (done > 0) {
      bg = AppTheme.success.withValues(alpha: 0.15);
      fg = AppTheme.success;
      text = '✓';
    } else {
      bg = scheme.surfaceContainerHigh;
      fg = scheme.onSurfaceVariant;
      text = '0';
    }
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 1.5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            context.l10n.stage(stage).substring(0, 3),
            style: TextStyle(fontSize: 10, color: fg, height: 1),
          ),
          const SizedBox(height: 2),
          FittedBox(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: fg,
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
