import 'package:flutter/material.dart';

import '../../../core/domain/enums.dart';
import '../../../core/format/format.dart';
import '../../../core/ui/l10n.dart';
import '../../../core/ui/theme.dart';
import '../production_models.dart';

/// Partiya holati — app ishlatmagan odam ham bir qarashda tushunadi:
/// * progress chizig'i: qadoqlangan / bichilgan dona;
/// * ostida faqat ish kutayotgan bosqichlar, to'liq nomi bilan
///   ("Tikuv · 120").
class BatchProgress extends StatelessWidget {
  const BatchProgress({super.key, required this.stages, required this.cutQty});

  final List<BatchStage> stages;
  final int cutQty;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final byStage = {for (final s in stages) s.stage: s};
    final cut = byStage[Stage.bichuv]?.done ?? cutQty;
    final packed = byStage[Stage.upakovka]?.done ?? 0;
    final waiting = [
      for (final st in Stage.values)
        if ((byStage[st]?.enabled ?? false) && (byStage[st]?.waiting ?? 0) > 0) byStage[st]!,
    ];
    final ratio = cut <= 0 ? 0.0 : (packed / cut).clamp(0.0, 1.0);
    final done = cut > 0 && packed >= cut;
    final semantic = [
      l10n.packedOf(Fmt.integer(packed), Fmt.integer(cut)),
      for (final w in waiting) '${l10n.stage(w.stage)}: ${w.waiting}',
    ].join(', ');
    return Semantics(
      label: semantic,
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  cut <= 0
                      ? l10n.notCutYet
                      : (done ? l10n.allPacked : l10n.packedOf(Fmt.integer(packed), Fmt.integer(cut))),
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: done ? AppColors.success : AppColors.ink2,
                  ),
                ),
              ),
              if (cut > 0)
                Text(
                  '${(ratio * 100).round()}%',
                  style: AppTheme.number(context, size: 16, color: done ? AppColors.success : AppColors.ink),
                ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 8,
              color: done ? AppColors.success : AppColors.primary,
            ),
          ),
          if (waiting.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final w in waiting)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.warningSoft,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: '${l10n.stage(w.stage)}  '),
                          TextSpan(
                            text: Fmt.integer(w.waiting),
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                      style: const TextStyle(fontSize: 14, color: AppColors.warning, fontWeight: FontWeight.w600),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// 8 katakli progress (keng jadval uchun): har katakda bosqich nomi va
/// kutayotgan dona. O'chirilgan bosqich kulrang, chiziqcha bilan.
class StageStrip extends StatelessWidget {
  const StageStrip({super.key, required this.stages, this.cellHeight = 44});

  final List<BatchStage> stages;
  final double cellHeight;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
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
              child: _Cell(stage: st, data: byStage[st], height: cellHeight),
            ),
        ],
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({required this.stage, required this.data, required this.height});

  final Stage stage;
  final BatchStage? data;
  final double height;

  @override
  Widget build(BuildContext context) {
    final enabled = data?.enabled ?? true;
    final waiting = data?.waiting ?? 0;
    final done = data?.done ?? 0;
    final Color bg;
    final Color fg;
    String? text;
    if (!enabled) {
      bg = AppColors.fill;
      fg = AppColors.ink3;
      text = '–';
    } else if (stage == Stage.bichuv) {
      bg = done > 0 ? AppColors.successSoft : AppColors.fill;
      fg = done > 0 ? AppColors.success : AppColors.ink2;
      text = done > 0 ? null : '0';
    } else if (waiting > 0) {
      bg = AppColors.warningSoft;
      fg = AppColors.warning;
      text = Fmt.integer(waiting);
    } else if (done > 0) {
      bg = AppColors.successSoft;
      fg = AppColors.success;
      text = null;
    } else {
      bg = AppColors.fill;
      fg = AppColors.ink2;
      text = '0';
    }
    // null — bosqich tugagan: belgi chiziladi.
    final Widget value = text == null
        ? Icon(Icons.check_rounded, size: 18, color: fg)
        : Text(
            text,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: fg, height: 1),
          );
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      padding: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            child: Text(
              context.l10n.stage(stage),
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: fg, height: 1.1),
            ),
          ),
          const SizedBox(height: 3),
          FittedBox(child: value),
        ],
      ),
    );
  }
}
