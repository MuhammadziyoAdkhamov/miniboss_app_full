import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/states.dart';
import '../models/garment_models.dart';
import '../warehouse/warehouse_models.dart';
import '../warehouse/warehouse_repository.dart';
import '../workers/worker_models.dart';
import '../workers/workers_repository.dart';
import 'production_models.dart';
import 'production_providers.dart';
import 'production_repository.dart';

/// Filialning qoldig'i bor xomashyo lotlari.
final _lotsProvider = FutureProvider.autoDispose.family<List<RawMaterial>, int>(
  (ref, branchId) =>
      ref.watch(warehouseRepositoryProvider).materialsWithStock(branchId),
);

/// Bosqich lavozimidagi faol hodimlar.
final _stageWorkersProvider = FutureProvider.autoDispose
    .family<List<Worker>, (int, Position)>(
  (ref, key) =>
      ref.watch(workersRepositoryProvider).activeByPosition(key.$1, key.$2),
);

// ═══════════════════════════════════════════════════════════════════════
// Yangi partiya
// ═══════════════════════════════════════════════════════════════════════

class _LotRow {
  RawMaterial? material;
  final kg = TextEditingController();
}

/// "Yangi partiya": xomashyo lotini tanlash (yonida qoldig'i), kg*,
/// "+ Yana lot", Izoh. Kg qoldiqdan oshsa maydon qizil, "Saqlash" o'chadi.
class NewBatchForm extends ConsumerStatefulWidget {
  const NewBatchForm({super.key, required this.branchId});

  final int branchId;

  @override
  ConsumerState<NewBatchForm> createState() => _NewBatchFormState();
}

class _NewBatchFormState extends ConsumerState<NewBatchForm>
    with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  final _rows = [_LotRow()];
  final _note = TextEditingController();

  @override
  void dispose() {
    for (final r in _rows) {
      r.kg.dispose();
    }
    _note.dispose();
    super.dispose();
  }

  /// Shu qator uchun mavjud qoldiq: lot qoldig'i − boshqa qatorlarda shu
  /// lotdan olingan kg.
  double _available(int index) {
    final m = _rows[index].material;
    if (m == null) return 0;
    var used = 0.0;
    for (var i = 0; i < _rows.length; i++) {
      if (i == index || _rows[i].material?.id != m.id) continue;
      used += Fmt.parse(_rows[i].kg.text) ?? 0;
    }
    return m.remainingKg - used;
  }

  bool get _anyExceeds {
    for (var i = 0; i < _rows.length; i++) {
      final kg = Fmt.parse(_rows[i].kg.text);
      if (kg != null && _rows[i].material != null && kg > _available(i) + 1e-9) {
        return true;
      }
    }
    return false;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(productionRepositoryProvider);
    Batch? created;
    await submit((key) async {
      created = await repo.create(
        branchId: widget.branchId,
        lots: [
          for (final r in _rows)
            LotInput(materialId: r.material!.id, kg: Fmt.parse(r.kg.text)!),
        ],
        note: _note.text.trim().isEmpty ? null : _note.text.trim(),
        key: key,
      );
    }, popOnSuccess: false);
    if (created != null && mounted) Navigator.of(context).pop(created);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final lots = ref.watch(_lotsProvider(widget.branchId));
    return AsyncView(
      value: lots,
      onRetry: () => ref.invalidate(_lotsProvider(widget.branchId)),
      isEmpty: (list) => list.isEmpty,
      empty: EmptyView(text: l10n.noLotsWithStock),
      builder: (materials) => FormScaffold(
        onChanged: resetIdempotencyKey,
        formKey: _formKey,
        saveLabel: l10n.save,
        submitting: submitting,
        canSave: !_anyExceeds,
        onSave: _save,
        children: [
          for (var i = 0; i < _rows.length; i++) _lotRow(i, materials),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              onPressed: () => setState(() => _rows.add(_LotRow())),
              icon: const Icon(Icons.add),
              label: Text(l10n.addLot),
            ),
          ),
          TextInput(controller: _note, label: l10n.note, maxLines: 2),
        ],
      ),
    );
  }

  Widget _lotRow(int i, List<RawMaterial> materials) {
    final l10n = context.l10n;
    final row = _rows[i];
    final available = _available(i);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: PickerField<RawMaterial>(
                    label: l10n.materialLot,
                    value: row.material,
                    items: materials,
                    itemLabel: (m) => m.title,
                    itemSubtitle: (m) => l10n.remainingLabel(Fmt.kg(m.remainingKg)),
                    serverError: serverError('materials.$i.raw_material_id'),
                    onChanged: (m) => setState(() {
                      row.material = m;
                      clearServerError('materials.$i.raw_material_id');
                    }),
                  ),
                ),
                if (_rows.length > 1)
                  IconButton(
                    tooltip: l10n.removeRow,
                    onPressed: () => setState(() {
                      _rows.removeAt(i).kg.dispose();
                    }),
                    icon: const Icon(Icons.close),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            NumberInput(
              controller: row.kg,
              label: l10n.kg,
              required: true,
              decimals: 2,
              suffixText: 'kg',
              max: row.material == null ? null : available,
              limitText: row.material == null
                  ? null
                  : l10n.remainingLabel(Fmt.kg(available)),
              serverError: serverError('materials.$i.kg') ??
                  (_rows.length == 1 ? serverError('kg') : null),
              onChanged: (_) => setState(() {
                clearServerError('materials.$i.kg');
                clearServerError('kg');
              }),
            ),
          ],
        ),
      ),
    );
  }
}

/// Partiya izohini tahrirlash.
class BatchNoteForm extends ConsumerStatefulWidget {
  const BatchNoteForm({super.key, required this.batch});

  final Batch batch;

  @override
  ConsumerState<BatchNoteForm> createState() => _BatchNoteFormState();
}

class _BatchNoteFormState extends ConsumerState<BatchNoteForm>
    with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final _note = TextEditingController(text: widget.batch.note);

  @override
  void dispose() {
    _note.dispose();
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
      onSave: () => submit(
        (key) => ref.read(productionRepositoryProvider).updateNote(
              widget.batch.id,
              _note.text.trim().isEmpty ? null : _note.text.trim(),
              key: key,
            ),
      ),
      children: [TextInput(controller: _note, label: l10n.note, maxLines: 3)],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
// "Bajarildi"
// ═══════════════════════════════════════════════════════════════════════

class _WorkRow {
  _WorkRow([String qty = '']) : qty = TextEditingController(text: qty);

  Worker? worker;
  final TextEditingController qty;
}

/// "Bajarildi" oynasi: Hodim* (faqat shu lavozimdagi faol hodimlar),
/// Dona* (kutayotgandan oshmaydi), Sana* va summa. "+ Yana hodim".
/// Bichuvdagi birinchi yozuvda Model* tanlanadi.
class StageWorkForm extends ConsumerStatefulWidget {
  const StageWorkForm({super.key, required this.batch, required this.stage});

  final Batch batch;
  final BatchStage stage;

  @override
  ConsumerState<StageWorkForm> createState() => _StageWorkFormState();
}

class _StageWorkFormState extends ConsumerState<StageWorkForm>
    with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final List<_WorkRow> _rows;
  DateTime _date = DateTime.now();
  GarmentModel? _pickedModel;

  Stage get _stage => widget.stage.stage;
  bool get _isCutting => _stage == Stage.bichuv;
  bool get _needsModel => _isCutting && widget.batch.modelId == null;
  int get _waiting => widget.stage.waiting;

  @override
  void initState() {
    super.initState();
    // Dona avtomatik ravishda kutayotgan songa teng qilib taklif qilinadi.
    _rows = [_WorkRow(_isCutting || _waiting <= 0 ? '' : Fmt.editable(_waiting))];
  }

  @override
  void dispose() {
    for (final r in _rows) {
      r.qty.dispose();
    }
    super.dispose();
  }

  int _qty(int i) => Fmt.parseInt(_rows[i].qty.text) ?? 0;
  int get _total => [for (var i = 0; i < _rows.length; i++) _qty(i)].fold(0, (a, b) => a + b);

  /// Shu qatorga ruxsat etilgan eng ko'p dona.
  int? _maxFor(int i) {
    if (_isCutting) return null;
    final others = _total - _qty(i);
    return _waiting - others;
  }

  bool get _exceeds => !_isCutting && _total > _waiting;

  GarmentModel? _model(AsyncValue<GarmentModel>? loaded) {
    if (_needsModel) return _pickedModel;
    return loaded != null && loaded.hasValue ? loaded.requireValue : null;
  }

  double? _rate(GarmentModel? m) {
    if (m == null) return null;
    final p = m.priceOf(_stage);
    return stageRate(
      price: p.price,
      extraService: m.extraService,
      dtf: _isCutting ? m.dtfPrice : 0,
    );
  }

  Future<void> _save(GarmentModel? model) async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = context.l10n;
    final total = _total;
    await submit(
      (key) => ref.read(productionRepositoryProvider).addWork(
            batchId: widget.batch.id,
            stage: _stage,
            date: _date,
            modelId: _needsModel ? model?.id : null,
            lines: [
              for (var i = 0; i < _rows.length; i++)
                WorkLine(workerId: _rows[i].worker!.id, qty: _qty(i)),
            ],
            key: key,
          ),
      successMessage: _stage == Stage.upakovka
          ? l10n.stockedMessage(Fmt.integer(total))
          : l10n.saved,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final workers = ref.watch(
      _stageWorkersProvider((widget.batch.branchId, _stage.position)),
    );
    final loadedModel = widget.batch.modelId == null
        ? null
        : ref.watch(modelByIdProvider(widget.batch.modelId!));
    final models = _needsModel ? ref.watch(activeModelsProvider) : null;
    final model = _model(loadedModel);
    final rate = _rate(model);

    return AsyncView(
      value: workers,
      onRetry: () => ref.invalidate(_stageWorkersProvider),
      isEmpty: (list) => list.isEmpty,
      empty: EmptyView(
        text: l10n.noWorkersForPosition(l10n.position(_stage.position)),
        icon: Icons.person_off_outlined,
      ),
      builder: (workerList) => FormScaffold(
        onChanged: resetIdempotencyKey,
        formKey: _formKey,
        saveLabel: l10n.save,
        submitting: submitting,
        canSave: !_exceeds && (!_needsModel || _pickedModel != null),
        onSave: () => _save(model),
        footer: _TotalLine(qty: _total, rate: rate),
        children: [
          if (!_isCutting)
            Text(
              l10n.waitingLabel(Fmt.integer(_waiting)),
              style: AppTheme.number(context, color: AppTheme.warning),
            ),
          if (_needsModel)
            PickerField<GarmentModel>(
              label: l10n.model,
              value: _pickedModel,
              items: models != null && models.hasValue ? models.requireValue : const [],
              itemLabel: (m) => m.title,
              serverError: serverError('model_id'),
              emptyText: l10n.emptyModels,
              onChanged: (m) => setState(() {
                _pickedModel = m;
                clearServerError('model_id');
              }),
            ),
          for (var i = 0; i < _rows.length; i++) _row(i, workerList, rate),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              onPressed: _rows.length >= workerList.length
                  ? null
                  : () => setState(() => _rows.add(_WorkRow())),
              icon: const Icon(Icons.person_add_alt),
              label: Text(l10n.addWorkerRow),
            ),
          ),
          DateInput(
            label: l10n.date,
            value: _date,
            onChanged: (d) => setState(() => _date = d),
          ),
        ],
      ),
    );
  }

  Widget _row(int i, List<Worker> workers, double? rate) {
    final l10n = context.l10n;
    final row = _rows[i];
    final chosen = {for (final r in _rows) if (r != row) r.worker?.id};
    final max = _maxFor(i);
    final qty = _qty(i);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: PickerField<Worker>(
                    label: l10n.worker,
                    value: row.worker,
                    items: workers,
                    itemLabel: (w) => w.fullName,
                    isItemEnabled: (w) => !chosen.contains(w.id),
                    serverError: serverError('entries.$i.worker_id'),
                    onChanged: (w) => setState(() {
                      row.worker = w;
                      clearServerError('entries.$i.worker_id');
                    }),
                  ),
                ),
                if (_rows.length > 1)
                  IconButton(
                    tooltip: l10n.removeRow,
                    onPressed: () => setState(() => _rows.removeAt(i).qty.dispose()),
                    icon: const Icon(Icons.close),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            NumberInput(
              controller: row.qty,
              label: l10n.qty,
              required: true,
              max: max,
              limitText: max == null ? null : l10n.waitingLabel(Fmt.integer(max < 0 ? 0 : max)),
              serverError: serverError('entries.$i.qty') ??
                  (i == _rows.length - 1 ? serverError('qty') : null),
              onChanged: (_) => setState(() {
                clearServerError('entries.$i.qty');
                clearServerError('qty');
              }),
            ),
            if (rate != null && qty > 0) ...[
              const SizedBox(height: 8),
              Text(
                l10n.lineAmount(
                  Fmt.integer(qty),
                  Fmt.integer(rate),
                  Fmt.uzs(qty * rate),
                ),
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TotalLine extends StatelessWidget {
  const _TotalLine({required this.qty, required this.rate});

  final int qty;
  final double? rate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: Text(
            '${l10n.total}: ${Fmt.pcs(qty)}',
            style: const TextStyle(fontSize: 17),
          ),
        ),
        if (rate != null)
          Text(Fmt.uzs(qty * rate!), style: AppTheme.number(context)),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
// "Brak"
// ═══════════════════════════════════════════════════════════════════════

/// "Brak": Dona*, Izoh. Dona kutayotgandan oshmaydi.
class DefectForm extends ConsumerStatefulWidget {
  const DefectForm({super.key, required this.batch, required this.stage});

  final Batch batch;
  final BatchStage stage;

  @override
  ConsumerState<DefectForm> createState() => _DefectFormState();
}

class _DefectFormState extends ConsumerState<DefectForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  final _qty = TextEditingController();
  final _note = TextEditingController();
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _qty.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final waiting = widget.stage.waiting;
    final qty = Fmt.parseInt(_qty.text) ?? 0;
    return FormScaffold(
      onChanged: resetIdempotencyKey,
      formKey: _formKey,
      saveLabel: l10n.save,
      submitting: submitting,
      canSave: qty <= waiting,
      onSave: () {
        if (!_formKey.currentState!.validate()) return;
        submit(
          (key) => ref.read(productionRepositoryProvider).addDefect(
                batchId: widget.batch.id,
                stage: widget.stage.stage,
                qty: qty,
                date: _date,
                note: _note.text.trim(),
                key: key,
              ),
        );
      },
      children: [
        NumberInput(
          controller: _qty,
          label: l10n.qty,
          required: true,
          autofocus: true,
          max: waiting,
          limitText: l10n.waitingLabel(Fmt.integer(waiting)),
          serverError: serverError('qty'),
          onChanged: (_) => setState(() => clearServerError('qty')),
        ),
        DateInput(
          label: l10n.date,
          value: _date,
          onChanged: (d) => setState(() => _date = d),
        ),
        TextInput(
          controller: _note,
          label: l10n.defectReason,
          required: true,
          maxLines: 2,
          serverError: serverError('note'),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
// Yozuvni tahrirlash
// ═══════════════════════════════════════════════════════════════════════

/// Bosqich yozuvini tahrirlash: dona va sana.
class RecordEditForm extends ConsumerStatefulWidget {
  const RecordEditForm({
    super.key,
    required this.record,
    required this.stage,
  });

  final StageRecord record;
  final BatchStage stage;

  @override
  ConsumerState<RecordEditForm> createState() => _RecordEditFormState();
}

class _RecordEditFormState extends ConsumerState<RecordEditForm>
    with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final _qty = TextEditingController(text: Fmt.editable(widget.record.qty));
  late DateTime _date = widget.record.date;

  @override
  void dispose() {
    _qty.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final r = widget.record;
    final max = r.stage == Stage.bichuv && !r.isDefect
        ? null
        : widget.stage.waiting + r.qty;
    final qty = Fmt.parseInt(_qty.text) ?? 0;
    return FormScaffold(
      onChanged: resetIdempotencyKey,
      formKey: _formKey,
      saveLabel: l10n.save,
      submitting: submitting,
      canSave: max == null || qty <= max,
      onSave: () {
        if (!_formKey.currentState!.validate()) return;
        submit(
          (key) => ref.read(productionRepositoryProvider).updateWork(
                r.id,
                qty: qty,
                date: _date,
                key: key,
              ),
        );
      },
      children: [
        if (r.workerName != null)
          Text(
            '${l10n.stage(r.stage)} · ${r.workerName}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        NumberInput(
          controller: _qty,
          label: l10n.qty,
          required: true,
          max: max,
          limitText: max == null ? null : l10n.maxLabel(Fmt.integer(max)),
          serverError: serverError('qty'),
          onChanged: (_) => setState(() => clearServerError('qty')),
        ),
        if (!r.isDefect && r.rate > 0 && qty > 0)
          Text(
            l10n.lineAmount(Fmt.integer(qty), Fmt.integer(r.rate), Fmt.uzs(qty * r.rate)),
            style: const TextStyle(fontSize: 16),
          ),
        DateInput(
          label: l10n.date,
          value: _date,
          onChanged: (d) => setState(() => _date = d),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════
// Qo'shimcha xarajat (faqat boshliq)
// ═══════════════════════════════════════════════════════════════════════

/// Partiyaning 1 dona mahsulotiga qo'shimcha xarajat (svet, suv, ijara...).
/// 0 — xarajatni olib tashlash.
class OverheadForm extends ConsumerStatefulWidget {
  const OverheadForm({super.key, required this.batch});

  final Batch batch;

  @override
  ConsumerState<OverheadForm> createState() => _OverheadFormState();
}

class _OverheadFormState extends ConsumerState<OverheadForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final _amount = TextEditingController(
    text: Fmt.editable(widget.batch.cost?.overheadUnit ?? 0),
  );

  @override
  void dispose() {
    _amount.dispose();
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
        final value = (Fmt.parse(_amount.text) ?? 0).round();
        submit(
          (key) => ref
              .read(productionRepositoryProvider)
              .setOverhead(widget.batch.id, value, key: key),
          successMessage: l10n.overheadSaved,
        );
      },
      children: [
        NumberInput(
          controller: _amount,
          label: l10n.overheadField,
          required: true,
          allowZero: true,
          autofocus: true,
          suffixText: l10n.currencyUzs,
          serverError: serverError('overhead_uzs'),
          onChanged: (_) => clearServerError('overhead_uzs'),
        ),
        Text(l10n.overheadRecalcNote, style: const TextStyle(fontSize: 15)),
      ],
    );
  }
}
