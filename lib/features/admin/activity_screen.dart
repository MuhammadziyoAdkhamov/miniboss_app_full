import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/access.dart';
import '../../core/auth/auth_controller.dart';
import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/paged_list.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import 'admin_models.dart';
import 'admin_repository.dart';

final _usersForFilterProvider = FutureProvider.autoDispose<List<AppUser>>(
  (ref) async => (await ref.watch(adminRepositoryProvider).users(page: 1, limit: 200)).items,
);

/// 12. Faoliyat lentasi (boshliq va bosh manager): kim, rol, filial, amal,
/// vaqt. Filtrlar: foydalanuvchi, filial, sana. Tahrirlangan yozuvga
/// bosilsa — oldingi va yangi qiymatlar.
class ActivityScreen extends ConsumerStatefulWidget {
  const ActivityScreen({super.key});

  @override
  ConsumerState<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends ConsumerState<ActivityScreen> {
  AppUser? _user;
  int? _branch;
  DateTimeRange? _range;

  Future<void> _pickUser(List<AppUser> users) async {
    final l10n = context.l10n;
    final picked = await showPicker<AppUser>(
      context,
      title: l10n.user,
      items: users,
      itemLabel: (u) => u.fullName,
      itemSubtitle: (u) => l10n.role(u.role),
    );
    if (picked != null) setState(() => _user = picked);
  }

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 2),
      lastDate: now,
      initialDateRange: _range,
    );
    if (picked != null) setState(() => _range = picked);
  }

  void _showDiff(ActivityEntry e) {
    final l10n = context.l10n;
    final keys = {...e.before.keys, ...e.after.keys}.toList()..sort();
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(e.action),
        content: SizedBox(
          width: 480,
          child: SingleChildScrollView(
            child: Table(
              columnWidths: const {
                0: FlexColumnWidth(2),
                1: FlexColumnWidth(3),
                2: FlexColumnWidth(3),
              },
              border: TableBorder.symmetric(
                inside: BorderSide(color: Theme.of(dialogContext).dividerColor),
              ),
              children: [
                TableRow(
                  children: [
                    _cell(l10n.field, bold: true),
                    _cell(l10n.before, bold: true),
                    _cell(l10n.after, bold: true),
                  ],
                ),
                for (final k in keys)
                  if ('${e.before[k]}' != '${e.after[k]}')
                    TableRow(
                      children: [
                        _cell(k),
                        _cell('${e.before[k] ?? '—'}'),
                        _cell('${e.after[k] ?? '—'}'),
                      ],
                    ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  Widget _cell(String text, {bool bold = false}) => Padding(
        padding: const EdgeInsets.all(8),
        child: Text(
          text,
          style: TextStyle(fontSize: 16, fontWeight: bold ? FontWeight.w700 : null),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final session = ref.watch(sessionProvider);
    // Foydalanuvchilar ro'yxati faqat boshliqqa ochiq.
    final isBoss = session.me.role == Role.boss;
    final users = isBoss ? ref.watch(_usersForFilterProvider) : null;
    final userList = users != null && users.hasValue ? users.requireValue : const <AppUser>[];
    return SectionScaffold(
      section: Section.activity,
      title: l10n.section(Section.activity, role: session.me.role),
      showBranchPicker: false,
      // Lenta tabiatan faqat o'qiladi — "Faqat ko'rish" belgisi ortiqcha.
      accessOverride: Access.edit,
      body: Column(
        children: [
          FilterBar(
            children: [
              if (isBoss)
                InputChip(
                avatar: const Icon(Icons.person_outline, size: 20),
                label: Text(_user?.fullName ?? l10n.allUsers),
                onPressed: () => _pickUser(userList),
                onDeleted: _user == null ? null : () => setState(() => _user = null),
              ),
              ChoiceChip(
                label: Text(l10n.allBranches),
                selected: _branch == null,
                onSelected: (_) => setState(() => _branch = null),
              ),
              for (final b in session.branches)
                ChoiceChip(
                  label: Text(b.name),
                  selected: _branch == b.id,
                  onSelected: (_) => setState(() => _branch = b.id),
                ),
              InputChip(
                avatar: const Icon(Icons.date_range, size: 20),
                label: Text(
                  _range == null
                      ? l10n.dateRange
                      : '${Fmt.date(_range!.start)} – ${Fmt.date(_range!.end)}',
                ),
                onPressed: _pickRange,
                onDeleted: _range == null ? null : () => setState(() => _range = null),
              ),
            ],
          ),
          Expanded(
            child: PagedListView<ActivityEntry>(
              filterKey: (_user?.id, _branch, _range),
              emptyText: l10n.emptyActivity,
              fetch: (page) => ref.read(adminRepositoryProvider).activity(
                    page: page,
                    userId: _user?.id,
                    branchId: _branch,
                    from: _range?.start,
                    to: _range?.end,
                  ),
              itemBuilder: (context, e) => Card(
                child: ListTile(
                  onTap: e.isEdit ? () => _showDiff(e) : null,
                  leading: Icon(e.isEdit ? Icons.edit_note : Icons.bolt_outlined),
                  title: Text(e.action),
                  subtitle: Text(
                    [
                      e.userName,
                      l10n.role(e.role),
                      if (e.branchId != null) session.branchName(e.branchId),
                      Fmt.dateTime(e.createdAt),
                    ].join(' · '),
                  ),
                  trailing: e.isEdit
                      ? StatusBadge(l10n.edited, color: Theme.of(context).colorScheme.primary)
                      : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
