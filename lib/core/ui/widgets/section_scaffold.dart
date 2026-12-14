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
            icon: const Icon(Icons.add),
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
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        bottom: bottom,
        actions: [
          ...actions,
          if (showBranchPicker) const BranchPicker(),
          const ProfileMenu(),
          const SizedBox(width: 4),
        ],
      ),
      body: content,
      floatingActionButton: fab,
    );
  }
}

/// Tepadagi "Faqat ko'rish" belgisi.
class ViewOnlyBanner extends StatelessWidget {
  const ViewOnlyBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      liveRegion: true,
      child: Container(
        width: double.infinity,
        color: scheme.tertiaryContainer,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Icon(Icons.visibility_outlined, color: scheme.onTertiaryContainer),
            const SizedBox(width: 8),
            Text(
              context.l10n.viewOnly,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: scheme.onTertiaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Boshliq "Hammasi" ni tanlaganda: yozish uchun filial tanlash kerak.
class PickBranchBanner extends StatelessWidget {
  const PickBranchBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      color: scheme.secondaryContainer,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: scheme.onSecondaryContainer),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              context.l10n.pickBranchToEdit,
              style: TextStyle(fontSize: 15, color: scheme.onSecondaryContainer),
            ),
          ),
        ],
      ),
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
    final compact = !Breakpoints.isWide(context);
    return PopupMenuButton<int?>(
      tooltip: l10n.branch,
      initialValue: selected,
      onSelected: (v) => ref.read(selectedBranchProvider.notifier).select(v),
      itemBuilder: (_) => [
        for (final o in options)
          PopupMenuItem<int?>(
            value: o,
            height: 52,
            child: Text(label(o), style: const TextStyle(fontSize: 17)),
          ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Chip(
          avatar: const Icon(Icons.store_mall_directory_outlined, size: 20),
          label: Text(
            compact && selected != null ? '$selected' : label(selected),
            style: const TextStyle(fontSize: 15),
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
      icon: CircleAvatar(
        radius: 18,
        child: Text(
          auth.me.fullName.isEmpty ? '?' : auth.me.fullName[0],
          style: const TextStyle(fontWeight: FontWeight.w700),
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
