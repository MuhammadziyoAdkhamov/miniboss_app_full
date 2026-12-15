import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/access.dart';
import '../../auth/auth_controller.dart';
import '../../domain/enums.dart';
import '../l10n.dart';
import '../theme.dart';
import 'fields.dart';
import 'form_panel.dart';

/// Bo'lim ekranining qobig'i: sarlavha, filial tanlash (boshliq va bosh
/// manager), profil menyusi, "Faqat ko'rish" belgisi va qo'shish tugmasi.
///
/// Qo'shish tugmasi faqat [Access.edit] da ko'rinadi.
class SectionScaffold extends ConsumerWidget {
  const SectionScaffold({
    super.key,
    required this.section,
    required this.title,
    required this.body,
    this.onAdd,
    this.addLabel,
    this.actions = const [],
    this.bottom,
    this.embedded = false,
    this.showBranchPicker = true,
    this.accessOverride,
  });

  final Section section;
  final String title;
  final Widget body;

  /// Qo'shish amali (FAB).
  final VoidCallback? onAdd;
  final String? addLabel;
  final List<Widget> actions;
  final PreferredSizeWidget? bottom;

  /// Boshqa ekran ichida (masalan, Ombor tablarida) — AppBar chizilmaydi.
  final bool embedded;
  final bool showBranchPicker;
  final Access? accessOverride;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = accessOverride ?? ref.watch(accessProvider(section));
    final showFab = access == Access.edit && onAdd != null;
    final content = Column(
      children: [
        if (access == Access.view) const ViewOnlyBanner(),
        if (access == Access.pickBranch) const PickBranchBanner(),
        Expanded(child: body),
      ],
    );
    final fab = showFab
        ? FloatingActionButton.extended(
            heroTag: '${section.name}-add',
            onPressed: onAdd,
            icon: const Icon(Icons.add_rounded, size: 26),
            label: Text(addLabel ?? context.l10n.add),
          )
        : null;
    if (embedded) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: content,
        floatingActionButton: fab,
      );
    }
    final actionWidgets = [
      ...actions,
      if (showBranchPicker) const BranchPicker(),
      const ProfileMenu(),
      const SizedBox(width: 8),
    ];
    // iOS "katta sarlavha": telefondagi asosiy (orqaga qaytilmaydigan)
    // ekranlarda sarlavha tugmalar ostida alohida qatorda turadi — uzun
    // nom ham, filial tanlash ham sig'adi.
    final isRoot = !(ModalRoute.of(context)?.impliesAppBarDismissal ?? false);
    final largeTitle = isRoot && !Breakpoints.isWide(context);
    if (largeTitle) {
      final bottomHeight = bottom?.preferredSize.height ?? 0;
      return Scaffold(
        appBar: AppBar(
          toolbarHeight: 52,
          automaticallyImplyLeading: false,
          actions: actionWidgets,
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(50 + bottomHeight),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 50,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Align(
                      alignment: AlignmentDirectional.bottomStart,
                      child: Semantics(
                        header: true,
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                    ),
                  ),
                ),
                ?bottom,
              ],
            ),
          ),
        ),
        body: content,
        floatingActionButton: fab,
      );
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: isRoot ? Theme.of(context).textTheme.headlineSmall : null,
        ),
        toolbarHeight: isRoot ? 68 : null,
        bottom: bottom,
        actions: actionWidgets,
      ),
      body: content,
      floatingActionButton: fab,
    );
  }
}

/// Ekran tepasidagi yumaloq izoh kartochkasi (ko'rish rejimi va h.k.).
class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.text, required this.bg, required this.fg});

  final IconData icon;
  final String text;
  final Color bg;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            Icon(icon, color: fg, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: fg),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tepadagi "Faqat ko'rish" belgisi.
class ViewOnlyBanner extends StatelessWidget {
  const ViewOnlyBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return _Notice(
      icon: Icons.visibility_outlined,
      text: context.l10n.viewOnly,
      bg: scheme.tertiaryContainer,
      fg: scheme.onTertiaryContainer,
    );
  }
}

/// Boshliq "Hammasi" ni tanlaganda: yozish uchun filial tanlash kerak.
class PickBranchBanner extends StatelessWidget {
  const PickBranchBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return _Notice(
      icon: Icons.info_outline_rounded,
      text: context.l10n.pickBranchToEdit,
      bg: scheme.secondaryContainer,
      fg: scheme.onSecondaryContainer,
    );
  }
}

/// Filial tanlash (boshliq: Hammasi/1/2/3, bosh manager: 1/2/3).
class BranchPicker extends ConsumerWidget {
  const BranchPicker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    if (auth is! SignedIn || !canSelectBranch(auth.me.role)) {
      return const SizedBox.shrink();
    }
    final l10n = context.l10n;
    final selected = ref.watch(selectedBranchProvider);
    final options = <int?>[
      if (auth.me.role == Role.boss) null,
      for (final b in auth.branches) b.id,
    ];
    String label(int? id) => id == null ? l10n.allBranches : auth.branchName(id);
    return PopupMenuButton<int?>(
      tooltip: l10n.branch,
      initialValue: selected,
      position: PopupMenuPosition.under,
      onSelected: (v) => ref.read(selectedBranchProvider.notifier).select(v),
      itemBuilder: (_) => [
        for (final o in options)
          PopupMenuItem<int?>(
            value: o,
            height: 52,
            child: Row(
              children: [
                Icon(
                  o == selected ? Icons.check_rounded : null,
                  color: AppColors.primary,
                  size: 22,
                ),
                const SizedBox(width: 10),
                Text(label(o), style: const TextStyle(fontSize: 17)),
              ],
            ),
          ),
      ],
      child: Semantics(
        button: true,
        label: '${l10n.branch}: ${label(selected)}',
        excludeSemantics: true,
        child: Container(
          // Barmoq uchun kamida 48 px.
          height: 48,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.only(left: 14, right: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.storefront_rounded, size: 20, color: AppColors.primary),
              const SizedBox(width: 6),
              Text(
                label(selected),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.ink),
              ),
              const Icon(Icons.expand_more_rounded, size: 22, color: AppColors.ink2),
            ],
          ),
        ),
      ),
    );
  }
}

/// Profil menyusi: ism, rol va "Chiqish".
class ProfileMenu extends ConsumerWidget {
  const ProfileMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    if (auth is! SignedIn) return const SizedBox.shrink();
    final l10n = context.l10n;
    return PopupMenuButton<String>(
      tooltip: l10n.profile,
      position: PopupMenuPosition.under,
      icon: Container(
        width: 38,
        height: 38,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.navy2, AppColors.navy],
          ),
        ),
        child: Text(
          auth.me.fullName.isEmpty ? '?' : auth.me.fullName.characters.first.toUpperCase(),
          style: const TextStyle(fontWeight: FontWeight.w700, color: Colors.white, fontSize: 16),
        ),
      ),
      onSelected: (v) async {
        if (v == 'logout') {
          unawaited(ref.read(authControllerProvider.notifier).logout());
        } else if (v == 'password') {
          unawaited(
            openFormPanel<bool>(
              context,
              title: l10n.changePassword,
              builder: (_) => const ChangePasswordForm(),
            ),
          );
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem<String>(
          enabled: false,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(auth.me.fullName),
            subtitle: Text(
              [
                l10n.role(auth.me.role),
                if (auth.me.branchId != null) auth.branchName(auth.me.branchId),
              ].join(' · '),
            ),
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem<String>(
          value: 'password',
          height: 52,
          child: Row(
            children: [
              const Icon(Icons.password),
              const SizedBox(width: 12),
              Text(l10n.changePassword, style: const TextStyle(fontSize: 17)),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'logout',
          height: 52,
          child: Row(
            children: [
              const Icon(Icons.logout),
              const SizedBox(width: 12),
              Text(l10n.logout, style: const TextStyle(fontSize: 17)),
            ],
          ),
        ),
      ],
    );
  }
}

/// O'z parolini o'zgartirish: eski parol + yangi parol (kamida 8 belgi).
/// Boshqa qurilmalardagi sessiyalar bekor bo'ladi.
class ChangePasswordForm extends ConsumerStatefulWidget {
  const ChangePasswordForm({super.key});

  @override
  ConsumerState<ChangePasswordForm> createState() => _ChangePasswordFormState();
}

class _ChangePasswordFormState extends ConsumerState<ChangePasswordForm>
    with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  final _old = TextEditingController();
  final _new = TextEditingController();
  final _repeat = TextEditingController();

  @override
  void dispose() {
    _old.dispose();
    _new.dispose();
    _repeat.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormScaffold(
      onChanged: resetIdempotencyKey,
      formKey: _formKey,
      saveLabel: l10n.save,
      submitting: submitting,
      onSave: () {
        if (!_formKey.currentState!.validate()) return;
        submit(
          (_) => ref
              .read(authControllerProvider.notifier)
              .changePassword(_old.text, _new.text),
          successMessage: l10n.passwordChanged,
        );
      },
      children: [
        TextInput(
          controller: _old,
          label: l10n.oldPassword,
          required: true,
          obscure: true,
          serverError: serverError('old_password'),
          onChanged: (_) => clearServerError('old_password'),
        ),
        TextInput(
          controller: _new,
          label: l10n.newPassword,
          required: true,
          obscure: true,
          serverError: serverError('new_password'),
          validator: (v) => (v ?? '').length < 8 ? l10n.passwordMin8 : null,
        ),
        TextInput(
          controller: _repeat,
          label: l10n.repeatPassword,
          required: true,
          obscure: true,
          validator: (v) => v != _new.text ? l10n.passwordsDontMatch : null,
        ),
      ],
    );
  }
}
