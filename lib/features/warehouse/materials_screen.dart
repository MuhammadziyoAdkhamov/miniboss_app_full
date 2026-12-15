import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/access.dart';
import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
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
import 'money_preview.dart';
import 'warehouse_models.dart';
import 'warehouse_repository.dart';

/// 3. Xomashyo: nomi, rangi, qoldiq / jami kg, narx, sana. Filtrlar:
/// "Qoldig'i bor" yoki "Hammasi", sana oralig'i, qidiruv.
class MaterialsScreen extends ConsumerStatefulWidget {
  const MaterialsScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<MaterialsScreen> createState() => _MaterialsScreenState();
}

class _MaterialsScreenState extends ConsumerState<MaterialsScreen> {
  final _controller = PagedController();
  final _search = TextEditingController();
  bool _onlyWithStock = true;
  DateTimeRange? _range;
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    _search.dispose();
    super.dispose();
  }

  Future<void> _openForm([RawMaterial? m]) async {
    final branch = m?.branchId ?? ref.read(selectedBranchProvider);
    if (branch == null) return;
    final l10n = context.l10n;
    final saved = await openFormPanel<bool>(
      context,
      title: m == null ? l10n.newMaterial : m.title,
      builder: (_) => MaterialForm(branchId: branch, material: m),
    );
    if (saved == true) _controller.refresh();
  }

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 3),
      lastDate: DateTime(now.year + 1),
      initialDateRange: _range,
    );
    if (picked != null) setState(() => _range = picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final branch = ref.watch(selectedBranchProvider);
    final canEdit = ref.watch(accessProvider(Section.materials)) == Access.edit;
    final wide = Breakpoints.isWide(context);
    final columns = [
      ColSpec(l10n.name, flex: 4),
      ColSpec(l10n.remainingTotal, flex: 3, numeric: true),
      ColSpec(l10n.pricePerKg, flex: 3, numeric: true),
      ColSpec(l10n.date, flex: 2, numeric: true),
    ];
    return SectionScaffold(
      section: Section.materials,
      title: l10n.navMaterials,
      embedded: widget.embedded,
      onAdd: _openForm,
      addLabel: l10n.newMaterial,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: TextField(
              controller: _search,
              decoration: InputDecoration(
                hintText: l10n.search,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: l10n.clear,
                        onPressed: () => setState(() {
                          _search.clear();
                          _query = '';
                        }),
                        icon: const Icon(Icons.close),
                      ),
              ),
              onSubmitted: (v) => setState(() => _query = v.trim()),
            ),
          ),
          FilterBar(
            children: [
              ChoiceChip(
                label: Text(l10n.withStock),
                selected: _onlyWithStock,
                onSelected: (_) => setState(() => _onlyWithStock = true),
              ),
              ChoiceChip(
                label: Text(l10n.all),
                selected: !_onlyWithStock,
                onSelected: (_) => setState(() => _onlyWithStock = false),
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
            child: PagedListView<RawMaterial>(
              controller: _controller,
              filterKey: (branch, _onlyWithStock, _range, _query),
              header: wide ? TableHeader(columns: columns) : null,
              emptyText: l10n.emptyMaterials,
              emptyActionLabel: canEdit ? l10n.newMaterial : null,
              onEmptyAction: canEdit ? _openForm : null,
              fetch: (page) => ref.read(warehouseRepositoryProvider).materials(
                    page: page,
                    branchId: branch,
                    onlyWithStock: _onlyWithStock,
                    from: _range?.start,
                    to: _range?.end,
                    query: _query,
                  ),
              itemBuilder: (context, m) => _MaterialTile(
                material: m,
                wide: wide,
                columns: columns,
                onLongPress: canEdit ? () => _actions(m) : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _actions(RawMaterial m) async {
    final l10n = context.l10n;
    await showItemActions(
      context,
      title: m.title,
      onEdit: () => _openForm(m),
      onDelete: () async {
        try {
          await ref.read(warehouseRepositoryProvider).deleteMaterial(m.id);
          showMessage(l10n.deleted);
          _controller.refresh();
        } on Object catch (e) {
          // Partiyaga berilgan lot — server xatosi ko'rsatiladi.
          showMessage(failureText(l10n, e), isError: true);
        }
      },
    );
  }
}

class _MaterialTile extends StatelessWidget {
  const _MaterialTile({
    required this.material,
    required this.wide,
    required this.columns,
    required this.onLongPress,
  });

  final RawMaterial material;
  final bool wide;
  final List<ColSpec> columns;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final m = material;
    final empty = m.remainingKg <= 0;
    final kgText = '${Fmt.decimal(m.remainingKg)} / ${Fmt.kg(m.totalKg)}';
    final kgColor = empty ? Theme.of(context).colorScheme.outline : null;
    if (wide) {
      return TableRowTile(
        columns: columns,
        semanticLabel: m.title,
        onLongPress: onLongPress,
        onTap: onLongPress,
        cells: [
          TextCell(m.title, bold: true),
          NumCell(kgText, color: kgColor),
          NumCell(Fmt.money(m.pricePerKg, m.currency)),
          TextCell(Fmt.date(m.date)),
        ],
      );
    }
    return Card(
      child: ListTile(
        // Bosish ham amallarni ochadi — bosib turishni bilmaganlar uchun.
        onTap: onLongPress,
        onLongPress: onLongPress,
        title: Text(m.title),
        subtitle: Text(
          '${Fmt.money(m.pricePerKg, m.currency)} / kg · ${Fmt.date(m.date)}',
        ),
        trailing: Text(kgText, style: AppTheme.number(context, color: kgColor, size: 17)),
      ),
    );
  }
}

/// Xomashyo formasi: Nomi*, Rangi, Hajmi (kg)*, 1 kg narxi*, Valyuta*,
/// Sana* (standart — bugun), Izoh.
class MaterialForm extends ConsumerStatefulWidget {
  const MaterialForm({super.key, required this.branchId, this.material});

  final int branchId;
  final RawMaterial? material;

  @override
  ConsumerState<MaterialForm> createState() => _MaterialFormState();
}

class _MaterialFormState extends ConsumerState<MaterialForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.material?.name);
  late final _color = TextEditingController(text: widget.material?.color);
  late final _kg = TextEditingController(text: Fmt.editable(widget.material?.totalKg));
  late final _price = TextEditingController(text: Fmt.editable(widget.material?.pricePerKg));
  late final _note = TextEditingController(text: widget.material?.note);
  late Currency _currency = widget.material?.currency ?? Currency.uzs;
  late DateTime _date = widget.material?.date ?? DateTime.now();

  @override
  void dispose() {
    for (final c in [_name, _color, _kg, _price, _note]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(warehouseRepositoryProvider);
    String? opt(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();
    final input = RawMaterialInput(
      branchId: widget.branchId,
      name: _name.text.trim(),
      color: opt(_color),
      kg: Fmt.parse(_kg.text)!,
      pricePerKg: Fmt.parse(_price.text)!,
      currency: _currency,
      date: _date,
      note: opt(_note),
    );
    await submit((key) {
      final id = widget.material?.id;
      return id == null
          ? repo.createMaterial(input, key: key)
          : repo.updateMaterial(id, input, key: key);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final kg = Fmt.parse(_kg.text);
    final price = Fmt.parse(_price.text);
    return FormScaffold(
      onChanged: resetIdempotencyKey,
      formKey: _formKey,
      saveLabel: l10n.save,
      submitting: submitting,
      onSave: _save,
      children: [
        TextInput(
          controller: _name,
          label: l10n.name,
          required: true,
          serverError: serverError('name'),
          onChanged: (_) => clearServerError('name'),
        ),
        TextInput(controller: _color, label: l10n.color),
        NumberInput(
          controller: _kg,
          label: l10n.volumeKg,
          required: true,
          decimals: 2,
          suffixText: 'kg',
          serverError: serverError('weight_kg'),
          onChanged: (_) => setState(() => clearServerError('weight_kg')),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: NumberInput(
                controller: _price,
                label: l10n.pricePerKg,
                required: true,
                decimals: _currency == Currency.usd ? 2 : 0,
                serverError: serverError('price_per_kg'),
                onChanged: (_) => setState(() => clearServerError('price_per_kg')),
              ),
            ),
            const SizedBox(width: 12),
            CurrencySwitch(
              value: _currency,
              onChanged: (c) => setState(() => _currency = c),
            ),
          ],
        ),
        UzsPreview(
          amountUsd: kg == null || price == null ? 0 : kg * price,
          date: _date,
          currency: _currency,
        ),
        DateInput(
          label: l10n.date,
          value: _date,
          onChanged: (d) => setState(() => _date = d),
        ),
        TextInput(controller: _note, label: l10n.note, maxLines: 2),
      ],
    );
  }
}
