import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/enums.dart';
import '../../format/format.dart';
import '../l10n.dart';
import '../theme.dart';

/// Majburiy maydon belgisi: `Nomi *`.
String req(String label) => '$label *';

/// Matn maydoni.
class TextInput extends StatelessWidget {
  const TextInput({
    super.key,
    required this.controller,
    required this.label,
    this.required = false,
    this.serverError,
    this.onChanged,
    this.keyboardType,
    this.maxLines = 1,
    this.obscure = false,
    this.suffix,
    this.validator,
    this.textInputAction,
    this.onSubmitted,
    this.autofocus = false,
    this.autofillHints,
    this.prefixIcon,
  });

  final TextEditingController controller;
  final String label;
  final bool required;
  final String? serverError;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final int maxLines;
  final bool obscure;
  final Widget? suffix;
  final FormFieldValidator<String>? validator;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;
  final Iterable<String>? autofillHints;
  final IconData? prefixIcon;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Parol, telefon va login maydonlarida klaviatura harfni o'zi katta
    // qilmasin va so'z taklif qilmasin — aks holda parol buziladi.
    final plain = obscure ||
        keyboardType == TextInputType.phone ||
        keyboardType == TextInputType.emailAddress ||
        keyboardType == TextInputType.number;
    return TextFormField(
      controller: controller,
      autofocus: autofocus,
      obscureText: obscure,
      keyboardType: keyboardType,
      maxLines: obscure ? 1 : maxLines,
      textInputAction: textInputAction,
      onFieldSubmitted: onSubmitted,
      autofillHints: autofillHints,
      autocorrect: !plain,
      enableSuggestions: !plain,
      style: const TextStyle(fontSize: 17, color: AppColors.ink),
      textCapitalization: plain ? TextCapitalization.none : TextCapitalization.sentences,
      decoration: InputDecoration(
        labelText: required ? req(label) : label,
        errorText: serverError,
        suffixIcon: suffix,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon, size: 22),
      ),
      onChanged: onChanged,
      validator: (v) {
        if (required && (v == null || v.trim().isEmpty)) {
          return l10n.fieldRequired;
        }
        return validator?.call(v);
      },
    );
  }
}

/// Raqam maydoni: raqamli klaviatura, guruhlash, chegara.
///
/// [max] dan oshsa maydon qizil bo'ladi va ostida [limitText] yoziladi
/// (masalan, "Qoldiq: 12,5 kg"). Ota forma "Saqlash" ni o'chiradi.
class NumberInput extends StatelessWidget {
  const NumberInput({
    super.key,
    required this.controller,
    required this.label,
    this.required = false,
    this.decimals = 0,
    this.max,
    this.limitText,
    this.serverError,
    this.onChanged,
    this.suffixText,
    this.allowZero = false,
    this.autofocus = false,
  });

  final TextEditingController controller;
  final String label;
  final bool required;
  final int decimals;
  final num? max;
  final String? limitText;
  final String? serverError;
  final ValueChanged<double?>? onChanged;
  final String? suffixText;
  final bool allowZero;
  final bool autofocus;

  /// Qiymat chegaradan oshganmi.
  bool get exceeds {
    final v = Fmt.parse(controller.text);
    return max != null && v != null && v > max! + 1e-9;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final over = exceeds;
    return TextFormField(
      controller: controller,
      autofocus: autofocus,
      keyboardType: TextInputType.numberWithOptions(decimal: decimals > 0),
      inputFormatters: [GroupedNumberFormatter(decimals: decimals)],
      style: AppTheme.number(context),
      decoration: InputDecoration(
        labelText: required ? req(label) : label,
        suffixText: suffixText,
        helperText: over ? null : limitText,
        errorText: serverError ?? (over ? limitText : null),
        errorMaxLines: 2,
      ),
      onChanged: (text) => onChanged?.call(Fmt.parse(text)),
      validator: (text) {
        final v = Fmt.parse(text);
        if (v == null) return required ? l10n.fieldRequired : null;
        if (v < 0 || (!allowZero && v == 0)) return l10n.mustBePositive;
        if (over) return limitText;
        return null;
      },
    );
  }
}

/// Valyuta almashtirgich: so'm / $.
class CurrencySwitch extends StatelessWidget {
  const CurrencySwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final Currency value;
  final ValueChanged<Currency> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Semantics(
      label: l10n.currency,
      child: SegmentedButton<Currency>(
        showSelectedIcon: false,
        style: SegmentedButton.styleFrom(minimumSize: const Size(64, 52)),
        segments: [
          ButtonSegment(value: Currency.uzs, label: Text(l10n.currencyUzs)),
          ButtonSegment(value: Currency.usd, label: Text(l10n.currencyUsd)),
        ],
        selected: {value},
        onSelectionChanged: (s) => onChanged(s.first),
      ),
    );
  }
}

/// Sana tanlagich. Standart qiymat — bugun.
class DateInput extends StatelessWidget {
  const DateInput({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.required = true,
    this.firstDate,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final bool required;
  final DateTime? firstDate;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () async {
          final now = DateTime.now();
          final picked = await showDatePicker(
            context: context,
            initialDate: value ?? now,
            firstDate: firstDate ?? DateTime(now.year - 5),
            lastDate: DateTime(now.year + 1, 12, 31),
          );
          if (picked != null) onChanged(picked);
        },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: required ? req(label) : label,
            suffixIcon: const Icon(Icons.calendar_month_rounded, color: AppColors.primary),
          ),
          child: Text(
            value == null ? '—' : Fmt.date(value!),
            style: const TextStyle(fontSize: 17, color: AppColors.ink),
          ),
        ),
      ),
    );
  }
}

/// Ro'yxatdan tanlash maydoni (qidiruv bilan oyna ochiladi).
class PickerField<T> extends StatelessWidget {
  const PickerField({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    this.itemSubtitle,
    this.required = true,
    this.serverError,
    this.enabled = true,
    this.searchable = true,
    this.isItemEnabled,
    this.emptyText,
  });

  final String label;
  final T? value;
  final List<T> items;
  final String Function(T) itemLabel;
  final String Function(T)? itemSubtitle;
  final ValueChanged<T> onChanged;
  final bool required;
  final String? serverError;
  final bool enabled;
  final bool searchable;
  final bool Function(T)? isItemEnabled;
  final String? emptyText;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormField<T>(
      initialValue: value,
      validator: (_) =>
          required && value == null ? l10n.fieldRequired : null,
      builder: (state) => Semantics(
        button: true,
        label: label,
        child: InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: !enabled
              ? null
              : () async {
                  final picked = await showPicker<T>(
                    context,
                    title: label,
                    items: items,
                    itemLabel: itemLabel,
                    itemSubtitle: itemSubtitle,
                    searchable: searchable,
                    isItemEnabled: isItemEnabled,
                    emptyText: emptyText,
                  );
                  if (picked != null) {
                    onChanged(picked);
                    state.didChange(picked);
                  }
                },
          child: InputDecorator(
            isEmpty: value == null,
            decoration: InputDecoration(
              labelText: required ? req(label) : label,
              enabled: enabled,
              errorText: serverError ?? state.errorText,
              suffixIcon: const Icon(Icons.arrow_drop_down),
            ),
            child: value == null
                ? null
                : Text(
                    itemLabel(value as T),
                    style: const TextStyle(fontSize: 17),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
          ),
        ),
      ),
    );
  }
}

/// Qidiruvli tanlash oynasi.
Future<T?> showPicker<T>(
  BuildContext context, {
  required String title,
  required List<T> items,
  required String Function(T) itemLabel,
  String Function(T)? itemSubtitle,
  bool searchable = true,
  bool Function(T)? isItemEnabled,
  String? emptyText,
}) {
  return showDialog<T>(
    context: context,
    builder: (dialogContext) => _PickerDialog<T>(
      title: title,
      items: items,
      itemLabel: itemLabel,
      itemSubtitle: itemSubtitle,
      searchable: searchable && items.length > 6,
      isItemEnabled: isItemEnabled,
      emptyText: emptyText,
    ),
  );
}

class _PickerDialog<T> extends StatefulWidget {
  const _PickerDialog({
    required this.title,
    required this.items,
    required this.itemLabel,
    required this.itemSubtitle,
    required this.searchable,
    required this.isItemEnabled,
    required this.emptyText,
  });

  final String title;
  final List<T> items;
  final String Function(T) itemLabel;
  final String Function(T)? itemSubtitle;
  final bool searchable;
  final bool Function(T)? isItemEnabled;
  final String? emptyText;

  @override
  State<_PickerDialog<T>> createState() => _PickerDialogState<T>();
}

class _PickerDialogState<T> extends State<_PickerDialog<T>> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final q = _query.toLowerCase();
    final filtered = widget.items
        .where((e) => q.isEmpty || widget.itemLabel(e).toLowerCase().contains(q))
        .toList();
    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480, maxHeight: 600),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Text(
                widget.title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            if (widget.searchable)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: l10n.search,
                    prefixIcon: const Icon(Icons.search),
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
              ),
            Flexible(
              child: filtered.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        widget.emptyText ?? l10n.nothingFound,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: filtered.length,
                      itemBuilder: (context, i) {
                        final item = filtered[i];
                        final enabled = widget.isItemEnabled?.call(item) ?? true;
                        return ListTile(
                          enabled: enabled,
                          title: Text(widget.itemLabel(item)),
                          subtitle: widget.itemSubtitle == null
                              ? null
                              : Text(widget.itemSubtitle!(item)),
                          onTap: () => Navigator.pop(context, item),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(l10n.cancel),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Raqamli klaviatura + faqat raqamlar (telefon uchun).
final phoneFormatters = <TextInputFormatter>[
  FilteringTextInputFormatter.allow(RegExp(r'[0-9+ ]')),
];
