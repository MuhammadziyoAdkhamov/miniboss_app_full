import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/auth/auth_controller.dart';
import '../core/domain/enums.dart';
import '../core/network/connectivity.dart';
import '../core/ui/l10n.dart';
import '../core/ui/theme.dart';
import '../core/ui/widgets/common.dart';
import 'menu.dart';

/// Ilova qobig'i. Ekran kengligiga qarab:
/// * telefon (< 600 px) — pastda menyu, ko'pi bilan 5 ta bo'lim,
///   qolganlari "Yana" ichida;
/// * planshet va web — chapda NavigationRail (keng ekranda yoyilgan).
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  static const maxBottomItems = 5;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    if (auth is! SignedIn) return child;
    final role = auth.me.role;
    final items = menuFor(role);
    final l10n = context.l10n;
    final selected = items.indexWhere(
      (i) => location == i.path || location.startsWith('${i.path}/'),
    );
    final width = MediaQuery.sizeOf(context).width;
    final body = Column(
      children: [
        const OfflineBanner(),
        Expanded(child: child),
      ],
    );

    if (width >= Breakpoints.compact) {
      final extended = width >= Breakpoints.expanded;
      return Scaffold(
        body: Row(
          children: [
            SafeArea(
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.sizeOf(context).height -
                        MediaQuery.paddingOf(context).vertical,
                  ),
                  child: IntrinsicHeight(
                    child: NavigationRail(
                      extended: extended,
                      minExtendedWidth: 230,
                      labelType: extended
                          ? NavigationRailLabelType.none
                          : NavigationRailLabelType.all,
                      leading: _RailHeader(extended: extended),
                      selectedIndex: selected < 0 ? null : selected,
                      onDestinationSelected: (i) => context.go(items[i].path),
                      destinations: [
                        for (final item in items)
                          NavigationRailDestination(
                            icon: Icon(item.icon),
                            selectedIcon: Icon(item.selectedIcon),
                            label: Text(
                              l10n.section(item.section, role: role),
                              style: const TextStyle(fontSize: 15),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const VerticalDivider(width: 1, color: AppColors.separator),
            Expanded(child: body),
          ],
        ),
      );
    }

    final overflow = items.length > maxBottomItems;
    final visible = overflow ? items.take(maxBottomItems - 1).toList() : items;
    final rest = overflow ? items.skip(maxBottomItems - 1).toList() : <NavItem>[];
    final inRest = selected >= visible.length;
    return Scaffold(
      body: body,
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.separator)),
        ),
        child: NavigationBar(
          selectedIndex: selected < 0 ? 0 : (inRest ? visible.length : selected),
          onDestinationSelected: (i) {
            if (i < visible.length) {
              context.go(visible[i].path);
            } else {
              _showMore(context, rest, role);
            }
          },
          destinations: [
            for (final item in visible)
              NavigationDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.selectedIcon),
                label: l10n.tabLabel(item.section, role: role),
                tooltip: l10n.section(item.section, role: role),
              ),
            if (overflow)
              NavigationDestination(
                icon: const Icon(Icons.grid_view_rounded),
                label: l10n.more,
              ),
          ],
        ),
      ),
    );
  }

  /// "Yana": qolgan bo'limlar — iOS uslubidagi guruhlangan ro'yxat.
  void _showMore(BuildContext context, List<NavItem> rest, Role role) {
    final l10n = context.l10n;
    showModalBottomSheet<void>(
      context: context,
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
                child: Text(l10n.more, style: Theme.of(context).textTheme.titleLarge),
              ),
              Card(
                child: Column(
                  children: [
                    for (final (i, item) in rest.indexed) ...[
                      if (i > 0) const Divider(indent: 68),
                      ListTile(
                        minTileHeight: 62,
                        leading: IconBadge(item.icon, color: _tints[i % _tints.length], size: 38),
                        title: Text(l10n.section(item.section, role: role)),
                        trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.ink3),
                        selected: location.startsWith(item.path),
                        onTap: () {
                          Navigator.pop(sheetContext);
                          context.go(item.path);
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static const _tints = [
    AppColors.violet,
    AppColors.teal,
    AppColors.primary,
    AppColors.pink,
    AppColors.warning,
    AppColors.indigo,
  ];
}

class _RailHeader extends StatelessWidget {
  const _RailHeader({required this.extended});

  final bool extended;

  @override
  Widget build(BuildContext context) {
    const logo = BrandMark();
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 16, 8, 20),
      child: extended
          ? const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                logo,
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MINIBOSS',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      'Tikuv sexi',
                      style: TextStyle(fontSize: 13, color: AppColors.ink2),
                    ),
                  ],
                ),
              ],
            )
          : logo,
    );
  }
}

/// Ekran tepasidagi qizil chiziq: "Internet yo'q".
class OfflineBanner extends ConsumerWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offline = ref.watch(isOfflineProvider);
    if (!offline) return const SizedBox.shrink();
    return Semantics(
      liveRegion: true,
      child: Material(
        color: AppTheme.danger,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Icon(Icons.wifi_off, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  context.l10n.noInternet,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
