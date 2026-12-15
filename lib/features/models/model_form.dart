import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/messenger.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/form_panel.dart';
import 'garment_models.dart';
import 'models_repository.dart';

/// Rasm hajmi chegarasi (5 MB).
const maxImageBytes = 5 * 1024 * 1024;

/// Stavka yozuvi: `2 000 + 300 = 2 300`. Bichuvda DTF ham qo'shiladi.
String rateBreakdown({
  required double price,
  required double extraService,
  double dtf = 0,
}) {
  final parts = [
    Fmt.integer(price),
    if (dtf > 0) Fmt.integer(dtf),
    if (extraService > 0) Fmt.integer(extraService),
  ];
  final total = stageRate(price: price, extraService: extraService, dtf: dtf);
  return '${parts.join(' + ')} = ${Fmt.integer(total)}';
}

class _StageRow {
  _StageRow(this.stage, {required this.enabled, String price = ''})
      : price = TextEditingController(text: price);

  final Stage stage;
  bool enabled;
  final TextEditingController price;
}

/// 6. Model formasi — bitta ekranda: rasm, nomi, rangi, qismlar (chip),
/// 8 qatorli bosqichlar jadvali, DTF, qo'shimcha xizmat va bir dona uchun
/// jami ish haqi.
class ModelForm extends ConsumerStatefulWidget {
  const ModelForm({super.key, this.model, this.readOnly = false});

  final GarmentModel? model;
  final bool readOnly;

  @override
  ConsumerState<ModelForm> createState() => _ModelFormState();
}

class _ModelFormState extends ConsumerState<ModelForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.model?.name);
  late final _color = TextEditingController(text: widget.model?.color);
  late final _dtf = TextEditingController(
    text: _num(widget.model?.dtfPrice),
  );
  late final _extra = TextEditingController(
    text: _num(widget.model?.extraService),
  );
  final _partInput = TextEditingController();
  final _partFocus = FocusNode();
  late final List<String> _parts = [...?widget.model?.parts];
  late final List<_StageRow> _stages = [
    for (final s in Stage.values)
      _StageRow(
        s,
        enabled: s.alwaysEnabled || (widget.model?.priceOf(s).enabled ?? true),
        price: _num(widget.model?.priceOf(s).price),
      ),
  ];
  bool _addingPart = false;
  Uint8List? _imageBytes;
  String _imageName = 'model.jpg';
  String _imageMime = 'image/jpeg';
  late final String? _imageUrl = widget.model?.imageUrl;

  static String _mimeFromName(String name) {
    final n = name.toLowerCase();
    if (n.endsWith('.png')) return 'image/png';
    if (n.endsWith('.webp')) return 'image/webp';
    return 'image/jpeg';
  }

  static String _num(double? v) => v == null || v == 0 ? '' : Fmt.editable(v);

  @override
  void dispose() {
    _name.dispose();
    _color.dispose();
    _dtf.dispose();
    _extra.dispose();
    _partInput.dispose();
    _partFocus.dispose();
    for (final s in _stages) {
      s.price.dispose();
    }
    super.dispose();
  }

  double get _extraValue => Fmt.parse(_extra.text) ?? 0;
  double get _dtfValue => Fmt.parse(_dtf.text) ?? 0;

  double _rateOf(_StageRow r) => stageRate(
        price: Fmt.parse(r.price.text) ?? 0,
        extraService: _extraValue,
        dtf: r.stage == Stage.bichuv ? _dtfValue : 0,
      );

  double get _totalRate => _stages
      .where((r) => r.enabled)
      .fold(0, (sum, r) => sum + _rateOf(r));

  void _addPart() {
    final text = _partInput.text.trim();
    if (text.isNotEmpty && !_parts.contains(text)) {
      setState(() => _parts.add(text));
    }
    _partInput.clear();
    _partFocus.requestFocus();
  }

  Future<void> _pickImage(ImageSource source) async {
    final l10n = context.l10n;
    final file = await ImagePicker().pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 85,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (bytes.length > maxImageBytes) {
      showMessage(l10n.imageTooLarge, isError: true);
      return;
    }
    if (!mounted) return;
    setState(() {
      _imageBytes = bytes;
      _imageName = file.name.isEmpty ? 'model.jpg' : file.name;
      _imageMime = file.mimeType ?? _mimeFromName(_imageName);
    });
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(modelsRepositoryProvider);
    await submit((key) async {
      final input = GarmentModelInput(
        name: _name.text.trim(),
        color: _color.text.trim().isEmpty ? null : _color.text.trim(),
        parts: _parts,
        stages: [
          for (final r in _stages)
            StagePrice(
              stage: r.stage,
              enabled: r.enabled,
              price: Fmt.parse(r.price.text) ?? 0,
            ),
        ],
        dtfPrice: _dtfValue,
        extraService: _extraValue,
      );
      final id = widget.model?.id;
      final saved = id == null
          ? await repo.create(input, key: key)
          : await repo.update(id, input, key: key);
      final bytes = _imageBytes;
      if (bytes != null) {
        await repo.uploadPhoto(
          saved.id,
          bytes,
          fileName: _imageName,
          mimeType: _imageMime,
        );
        _imageBytes = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final children = <Widget>[
      _imagePicker(),
      TextInput(
        controller: _name,
        label: l10n.name,
        required: true,
        serverError: serverError('name'),
        onChanged: (_) => clearServerError('name'),
      ),
      TextInput(controller: _color, label: l10n.color),
      _partsEditor(),
      _stagesTable(),
      NumberInput(
        controller: _extra,
        label: l10n.extraServiceOptional,
        suffixText: l10n.currencyUzs,
        allowZero: true,
        onChanged: (_) => setState(() {}),
      ),
    ];
    final footer = Row(
      children: [
        Expanded(
          child: Text(l10n.totalRatePerPiece, style: const TextStyle(fontSize: 16)),
        ),
        Text(Fmt.uzs(_totalRate), style: AppTheme.number(context)),
      ],
    );

    if (widget.readOnly) {
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          for (final c in children)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: AbsorbPointer(child: c),
            ),
          footer,
        ],
      );
    }
    return FormScaffold(
      onChanged: resetIdempotencyKey,
      formKey: _formKey,
      saveLabel: l10n.save,
      submitting: submitting,
      onSave: _save,
      footer: footer,
      children: children,
    );
  }

  Widget _imagePicker() {
    final l10n = context.l10n;
    final Widget preview = _imageBytes != null
        ? ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.memory(_imageBytes!, width: 96, height: 96, fit: BoxFit.cover),
          )
        : ModelImage(url: _imageUrl, name: _name.text, size: 96, radius: 12);
    return Row(
      children: [
        preview,
        const SizedBox(width: 16),
        if (!widget.readOnly)
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (!kIsWeb)
                  OutlinedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: Text(l10n.camera),
                  ),
                OutlinedButton.icon(
                  onPressed: () => _pickImage(ImageSource.gallery),
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(kIsWeb ? l10n.chooseFile : l10n.gallery),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _partsEditor() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.parts, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (final p in _parts)
              InputChip(
                label: Text(p),
                deleteButtonTooltipMessage: l10n.removePart(p),
                onDeleted: () => setState(() => _parts.remove(p)),
              ),
            if (_addingPart)
              SizedBox(
                width: 200,
                child: TextField(
                  controller: _partInput,
                  focusNode: _partFocus,
                  autofocus: true,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    hintText: l10n.partName,
                    isDense: true,
                  ),
                  onSubmitted: (_) => _addPart(),
                  onTapOutside: (_) {
                    _addPart();
                    setState(() => _addingPart = false);
                  },
                ),
              )
            else
              ActionChip(
                avatar: const Icon(Icons.add),
                label: Text(l10n.addPart),
                onPressed: () => setState(() => _addingPart = true),
              ),
          ],
        ),
      ],
    );
  }

  Widget _stagesTable() {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.stagePrices, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              for (final r in _stages) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 12, 8),
                  child: Row(
                    children: [
                      Switch(
                        value: r.enabled,
                        onChanged: r.stage.alwaysEnabled
                            ? null
                            : (v) => setState(() => r.enabled = v),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.stage(r.stage),
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: r.enabled ? null : scheme.outline,
                              ),
                            ),
                            if (r.enabled)
                              Text(
                                rateBreakdown(
                                  price: Fmt.parse(r.price.text) ?? 0,
                                  extraService: _extraValue,
                                  dtf: r.stage == Stage.bichuv ? _dtfValue : 0,
                                ),
                                style: TextStyle(fontSize: 16, color: scheme.onSurfaceVariant),
                              )
                            else
                              Text(
                                l10n.stageSkipped,
                                style: TextStyle(fontSize: 16, color: scheme.outline),
                              ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: NumberInput(
                          controller: r.price,
                          // Tor ustun: "Narx" + "so'm" qo'shimchasi to'liq sig'adi.
                          label: l10n.price,
                          suffixText: l10n.currencyUzs,
                          required: r.enabled,
                          allowZero: true,
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                    ],
                  ),
                ),
                if (r.stage == Stage.bichuv)
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(64, 0, 12, 12),
                    child: NumberInput(
                      controller: _dtf,
                      label: l10n.dtfOptional,
                      allowZero: true,
                      suffixText: l10n.currencyUzs,
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                if (r.stage != Stage.upakovka) const Divider(height: 1),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
