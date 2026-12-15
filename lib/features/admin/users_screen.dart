import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/access.dart';
import '../../core/auth/auth_controller.dart';
import '../../core/domain/enums.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/messenger.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/item_actions.dart';
import '../../core/ui/widgets/paged_list.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/table.dart';
import 'admin_models.dart';
import 'admin_repository.dart';

/// 11. Foydalanuvchilar (faqat boshliq): ism, rol, filial, holati.
/// "Bloklash" va "Parolni tiklash".
class UsersScreen extends ConsumerStatefulWidget {
  const UsersScreen({super.key});

  @override
  ConsumerState<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends ConsumerState<UsersScreen> {
  final _controller = PagedController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openForm([AppUser? user]) async {
    final l10n = context.l10n;
    final saved = await openFormPanel<bool>(
      context,
      title: user == null ? l10n.newUser : user.fullName,
      builder: (_) => UserForm(user: user),
    );
    if (saved == true) _controller.refresh();
  }

  Future<void> _actions(AppUser u) async {
    final l10n = context.l10n;
    final repo = ref.read(adminRepositoryProvider);
    await showItemActions(
      context,
      title: u.fullName,
      onEdit: () => _openForm(u),
      extra: [
        ItemAction(
          label: u.isBlocked ? l10n.unblock : l10n.block,
          icon: u.isBlocked ? Icons.lock_open : Icons.block,
          destructive: !u.isBlocked,
          onTap: () async {
            try {
              await repo.setBlocked(u.id, blocked: !u.isBlocked);
              showMessage(l10n.saved);
              _controller.refresh();
            } on Object catch (e) {
              showMessage(failureText(l10n, e), isError: true);
            }
          },
        ),
        ItemAction(
          label: l10n.resetPassword,
          icon: Icons.password,
          onTap: () => openFormPanel<bool>(
            context,
            title: '${l10n.resetPassword}: ${u.fullName}',
            builder: (_) => ResetPasswordForm(user: u),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final session = ref.watch(sessionProvider);
    final wide = Breakpoints.isWide(context);
    final columns = [
      ColSpec(l10n.fullName, flex: 4),
      ColSpec(l10n.roleLabel, flex: 3),
      ColSpec(l10n.branch, flex: 2),
      ColSpec(l10n.statusLabel, flex: 2),
    ];
    return SectionScaffold(
      section: Section.users,
      title: l10n.navUsers,
      showBranchPicker: false,
      onAdd: _openForm,
      addLabel: l10n.newUser,
      body: PagedListView<AppUser>(
        controller: _controller,
        header: wide ? TableHeader(columns: columns) : null,
        emptyText: l10n.emptyUsers,
        fetch: (page) => ref.read(adminRepositoryProvider).users(page: page),
        itemBuilder: (context, u) {
          final branch = u.branchId == null ? '—' : session.branchName(u.branchId);
          final status = u.isBlocked
              ? StatusBadge(l10n.blocked, color: AppTheme.danger, icon: Icons.block)
              : StatusBadge(l10n.statusActive, color: AppTheme.success);
          if (wide) {
            return TableRowTile(
              columns: columns,
              semanticLabel: u.fullName,
              onTap: () => _openForm(u),
              onLongPress: () => _actions(u),
              cells: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [TextCell(u.fullName, bold: true), TextCell(u.phone, muted: true)],
                ),
                TextCell(l10n.role(u.role)),
                TextCell(branch),
                status,
              ],
            );
          }
          return Card(
            child: ListTile(
              onTap: () => _openForm(u),
              onLongPress: () => _actions(u),
              leading: CircleAvatar(child: Text(u.fullName.characters.first)),
              title: Text(u.fullName),
              subtitle: Text('${l10n.role(u.role)} · $branch · ${u.phone}'),
              trailing: status,
            ),
          );
        },
      ),
    );
  }
}

/// Foydalanuvchi formasi: F.I.Sh.*, Telefon, Login*, Parol* (kamida 8),
/// Rol*, Filial (rolga qarab avtomatik qo'yiladi yoki majburiy bo'ladi).
class UserForm extends ConsumerStatefulWidget {
  const UserForm({super.key, this.user});

  final AppUser? user;

  @override
  ConsumerState<UserForm> createState() => _UserFormState();
}

class _UserFormState extends ConsumerState<UserForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.user?.fullName);
  late final _phone = TextEditingController(text: widget.user?.phone);
  final _password = TextEditingController();
  late Role? _role = widget.user?.role;
  late int? _branch = widget.user?.branchId;
  bool _obscure = true;

  bool get _isEdit => widget.user != null;

  @override
  void dispose() {
    for (final c in [_name, _phone, _password]) {
      c.dispose();
    }
    super.dispose();
  }

  /// Rolga qarab filial: bosh manager va omborchi — 1-filial, yordamchi —
  /// 2 yoki 3 (majburiy), boshliq va sotuvchi — filialsiz.
  void _onRole(Role role) {
    setState(() {
      _role = role;
      _branch = switch (role) {
        Role.headManager || Role.storekeeper => 1,
        Role.assistantManager => (_branch == 2 || _branch == 3) ? _branch : null,
        Role.boss || Role.seller => null,
      };
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(adminRepositoryProvider);
    final input = AppUserInput(
      fullName: _name.text.trim(),
      phone: _phone.text.trim(),
      password: _isEdit ? null : _password.text,
      role: _role!,
      branchId: _branch,
    );
    await submit((key) {
      final id = widget.user?.id;
      return id == null ? repo.createUser(input, key: key) : repo.updateUser(id, input, key: key);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final session = ref.watch(sessionProvider);
    final branchFixed = _role != Role.assistantManager;
    return FormScaffold(
      onChanged: resetIdempotencyKey,
      formKey: _formKey,
      saveLabel: l10n.save,
      submitting: submitting,
      onSave: _save,
      children: [
        TextInput(
          controller: _name,
          label: l10n.fullName,
          required: true,
          serverError: serverError('full_name'),
          onChanged: (_) => clearServerError('full_name'),
        ),
        TextInput(
          controller: _phone,
          label: l10n.phoneLogin,
          required: true,
          keyboardType: TextInputType.phone,
          serverError: serverError('phone'),
          onChanged: (_) => clearServerError('phone'),
        ),
        if (!_isEdit)
          TextInput(
            controller: _password,
            label: l10n.password,
            required: true,
            obscure: _obscure,
            serverError: serverError('password'),
            onChanged: (_) => clearServerError('password'),
            validator: (v) => (v ?? '').length < 8 ? l10n.passwordMin8 : null,
            suffix: IconButton(
              tooltip: _obscure ? l10n.showPassword : l10n.hidePassword,
              onPressed: () => setState(() => _obscure = !_obscure),
              icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
            ),
          ),
        PickerField<Role>(
          label: l10n.roleLabel,
          value: _role,
          items: Role.values,
          itemLabel: l10n.role,
          searchable: false,
          serverError: serverError('role'),
          onChanged: _onRole,
        ),
        if (_role != null && _role != Role.boss && _role != Role.seller)
          PickerField<int>(
            label: l10n.branch,
            value: _branch,
            enabled: !branchFixed,
            required: !branchFixed,
            items: const [2, 3],
            itemLabel: session.branchName,
            searchable: false,
            serverError: serverError('filial_id'),
            onChanged: (b) => setState(() => _branch = b),
          ),
      ],
    );
  }
}

/// "Parolni tiklash": yangi parol (kamida 8 belgi).
class ResetPasswordForm extends ConsumerStatefulWidget {
  const ResetPasswordForm({super.key, required this.user});

  final AppUser user;

  @override
  ConsumerState<ResetPasswordForm> createState() => _ResetPasswordFormState();
}

class _ResetPasswordFormState extends ConsumerState<ResetPasswordForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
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
          (key) => ref
              .read(adminRepositoryProvider)
              .resetPassword(widget.user.id, _password.text, key: key),
        );
      },
      children: [
        TextInput(
          controller: _password,
          label: l10n.newPassword,
          required: true,
          autofocus: true,
          serverError: serverError('password'),
          validator: (v) => (v ?? '').length < 8 ? l10n.passwordMin8 : null,
        ),
      ],
    );
  }
}
