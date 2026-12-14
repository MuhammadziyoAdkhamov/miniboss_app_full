import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/auth/auth_controller.dart';
import '../core/domain/enums.dart';
import '../core/network/connectivity.dart';
import '../core/ui/l10n.dart';
import '../core/ui/theme.dart';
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
            const VerticalDivider(width: 1),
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
      bottomNavigationBar: NavigationBar(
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
              label: l10n.section(item.section, role: role),
            ),
          if (overflow)
            NavigationDestination(
              icon: const Icon(Icons.more_horiz),
              label: l10n.more,
            ),
        ],
      ),
    );
  }

  void _showMore(BuildContext context, List<NavItem> rest, Role role) {
    final l10n = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final item in rest)
              ListTile(
                leading: Icon(item.icon),
                title: Text(l10n.section(item.section, role: role)),
                selected: location.startsWith(item.path),
                onTap: () {
                  Navigator.pop(sheetContext);
                  context.go(item.path);
                },
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _RailHeader extends StatelessWidget {
  const _RailHeader({required this.extended});

  final bool extended;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final logo = CircleAvatar(
      backgroundColor: scheme.primary,
      child: Icon(Icons.checkroom, color: scheme.onPrimary),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: extended
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                logo,
                const SizedBox(width: 12),
                Text(
                  context.l10n.appTitle,
                  style: Theme.of(context).textTheme.titleMedium,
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
