import 'package:flutter/material.dart';

import '../theme.dart';

/// Model rasmi. `data:` URL va oddiy URL ni qo'llaydi; rasm bo'lmasa —
/// nomning bosh harfi rangli fonda (rang nomdan olinadi, har model o'z
/// rangida).
class ModelImage extends StatelessWidget {
  const ModelImage({
    super.key,
    required this.url,
    required this.name,
    this.size = 48,
    this.radius,
  });

  final String? url;
  final String name;
  final double size;
  final double? radius;

  static const _palette = [
    (Color(0xFFE8F0FD), Color(0xFF0A62E0)),
    (Color(0xFFEFE9FC), Color(0xFF6A47D6)),
    (Color(0xFFE3F4F4), Color(0xFF0A7F86)),
    (Color(0xFFFFF0E0), Color(0xFFB85600)),
    (Color(0xFFFCE7EF), Color(0xFFC2185B)),
    (Color(0xFFE5F4EA), Color(0xFF1C8139)),
  ];

  @override
  Widget build(BuildContext context) {
    final r = radius ?? size * 0.26;
    final (bg, fg) = _palette[name.hashCode.abs() % _palette.length];
    final fallback = Container(
      width: size,
      height: size,
      color: bg,
      alignment: Alignment.center,
      child: Text(
        name.isEmpty ? '?' : name.characters.first.toUpperCase(),
        style: TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontSize: size * 0.42,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
    Widget image = fallback;
    final u = url;
    if (u != null && u.startsWith('data:')) {
      final data = UriData.parse(u).contentAsBytes();
      image = Image.memory(
        data,
        width: size,
        height: size,
        fit: BoxFit.cover,
        cacheWidth: (size * 3).round(),
        errorBuilder: (_, _, _) => fallback,
      );
    } else if (u != null && u.isNotEmpty) {
      image = Image.network(
        u,
        width: size,
        height: size,
        fit: BoxFit.cover,
        cacheWidth: (size * 3).round(),
        errorBuilder: (_, _, _) => fallback,
      );
    }
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(r),
        child: SizedBox(width: size, height: size, child: image),
      ),
    );
  }
}

/// iOS Sozlamalar uslubidagi rangli belgi: och fonli yumaloq kvadrat.
class IconBadge extends StatelessWidget {
  const IconBadge(this.icon, {super.key, this.color = AppColors.primary, this.size = 40});

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(size * 0.3),
      ),
      alignment: Alignment.center,
      child: Icon(icon, color: color, size: size * 0.55),
    );
  }
}

/// Katta raqamli kartochka (bosh ekran, statistika).
///
/// Tor joyda (telefon, 1 ustun) — ixcham qator: belgi, nom va raqam;
/// keng joyda — plitka.
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.note,
    this.onTap,
    this.valueColor,
    this.tint = AppColors.primary,
  });

  final String label;
  final String value;
  final IconData? icon;
  final String? note;
  final VoidCallback? onTap;
  final Color? valueColor;

  /// Belgi rangi.
  final Color tint;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final labelText = Text(
      label,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: AppColors.ink2),
    );
    Widget valueText(double size) => FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(value, style: AppTheme.number(context, size: size, color: valueColor)),
        );
    final noteText = note == null
        ? null
        : Text(note!, style: const TextStyle(fontSize: 16, color: AppColors.ink2));
    final chevron = onTap == null
        ? null
        : Icon(Icons.chevron_right_rounded, color: scheme.outline, size: 26);
    return Semantics(
      button: onTap != null,
      label: '$label: $value',
      excludeSemantics: true,
      child: Card(
        child: InkWell(
          onTap: onTap,
          child: LayoutBuilder(
            builder: (context, c) {
              if (c.maxWidth < 420) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 10, 14),
                  child: Row(
                    children: [
                      if (icon != null) ...[IconBadge(icon!, color: tint, size: 44), const SizedBox(width: 14)],
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            labelText,
                            const SizedBox(height: 2),
                            valueText(24),
                            if (noteText != null) ...[const SizedBox(height: 2), noteText],
                          ],
                        ),
                      ),
                      ?chevron,
                    ],
                  ),
                );
              }
              return Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        if (icon != null) IconBadge(icon!, color: tint),
                        const Spacer(),
                        ?chevron,
                      ],
                    ),
                    const SizedBox(height: 14),
                    labelText,
                    const SizedBox(height: 4),
                    valueText(28),
                    if (noteText != null) ...[const SizedBox(height: 4), noteText],
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Bitta kartochka ichida yonma-yon 2–4 ta ko'rsatkich (bosh ekran
/// tepasi): joyni tejaydi, ro'yxat ko'proq ko'rinadi.
class MetricStrip extends StatelessWidget {
  const MetricStrip({super.key, required this.items});

  final List<Metric> items;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: IntrinsicHeight(
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) const VerticalDivider(width: 1, indent: 4, endIndent: 4),
                Expanded(child: _MetricCell(items[i])),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class Metric {
  const Metric({required this.label, required this.value, this.color, this.icon});

  final String label;
  final String value;
  final Color? color;
  final IconData? icon;
}

class _MetricCell extends StatelessWidget {
  const _MetricCell(this.m);

  final Metric m;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${m.label}: ${m.value}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (m.icon != null) ...[
              Icon(m.icon, size: 22, color: m.color ?? AppColors.primary),
              const SizedBox(height: 6),
            ],
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(m.value, style: AppTheme.number(context, size: 22, color: m.color)),
            ),
            const SizedBox(height: 2),
            Text(
              m.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: const TextStyle(fontSize: 16, color: AppColors.ink2, height: 1.2),
            ),
          ],
        ),
      ),
    );
  }
}

/// Brend rangidagi asosiy kartochka (masalan, foyda): to'q ko'k fon,
/// oq matn, ostida 2–3 ta qo'shimcha qator.
class HeroCard extends StatelessWidget {
  const HeroCard({
    super.key,
    required this.label,
    required this.value,
    this.note,
    this.icon,
    this.rows = const [],
    this.onTap,
    this.valueColor = Colors.white,
  });

  final String label;
  final String value;
  final String? note;
  final IconData? icon;
  final List<(String, String)> rows;
  final VoidCallback? onTap;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    const muted = Color(0xFFB9C7E6);
    return Semantics(
      button: onTap != null,
      label: '$label: $value',
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTheme.radius + 4),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.navy2, AppColors.navy],
          ),
          boxShadow: const [
            BoxShadow(color: Color(0x400B1B3F), blurRadius: 24, offset: Offset(0, 10)),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppTheme.radius + 4),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (icon != null) ...[
                        Icon(icon, color: muted, size: 22),
                        const SizedBox(width: 8),
                      ],
                      Expanded(
                        child: Text(
                          label,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: muted),
                        ),
                      ),
                      if (onTap != null) const Icon(Icons.chevron_right_rounded, color: muted),
                    ],
                  ),
                  const SizedBox(height: 8),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(value, style: AppTheme.number(context, size: 34, color: valueColor)),
                  ),
                  if (note != null) ...[
                    const SizedBox(height: 2),
                    Text(note!, style: const TextStyle(fontSize: 16, color: muted)),
                  ],
                  if (rows.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Container(height: 1, color: const Color(0x26FFFFFF)),
                    const SizedBox(height: 12),
                    for (final (k, v) in rows)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(k, style: const TextStyle(fontSize: 16, color: muted)),
                            ),
                            Text(
                              v,
                              style: AppTheme.number(context, size: 16, color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Kartochkalar to'ri: telefonda 1, keng telefonda 2, planshet va web'da
/// 3 ustun.
class CardGrid extends StatelessWidget {
  const CardGrid({super.key, required this.children, this.minWidth = 260});

  final List<Widget> children;
  final double minWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= Breakpoints.compact;
        final columns = wide ? 3 : (c.maxWidth >= 520 ? 2 : 1);
        final gap = columns == 1 ? 10.0 : 14.0;
        final width = (c.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final child in children) SizedBox(width: width, child: child),
          ],
        );
      },
    );
  }
}

/// Bo'lim sarlavhasi (ro'yxat ichida).
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 10),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.3,
                  color: AppColors.ink,
                ),
              ),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Holat belgisi (yumaloq "pill"). Tor joyda matn qisqaradi, chetga
/// chiqmaydi.
class StatusBadge extends StatelessWidget {
  const StatusBadge(this.text, {super.key, required this.color, this.icon});

  final String text;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: color),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 16, color: color, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/// Filtr chiplari qatori (gorizontal aylanadi).
class FilterBar extends StatelessWidget {
  const FilterBar({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 62,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: children.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) => Center(child: children[i]),
      ),
    );
  }
}

/// Ilova belgisi: to'q ko'k gradientli yumaloq kvadratda ilgich.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2F6BFF), AppColors.navy2, AppColors.navy],
        ),
        boxShadow: const [
          BoxShadow(color: Color(0x330B1B3F), blurRadius: 12, offset: Offset(0, 4)),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(Icons.checkroom_rounded, color: Colors.white, size: size * 0.56),
    );
  }
}
