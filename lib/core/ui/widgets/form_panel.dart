import 'dart:async';

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../network/api_failure.dart';
import '../l10n.dart';
import '../messenger.dart';
import '../theme.dart';

/// Formani ochadi: telefonda to'liq ekran (yoki pastdan oyna, [asSheet]),
/// planshet va web'da o'ng panelda. Natija — forma `Navigator.pop` bilan
/// qaytargan qiymat (odatda `true` — saqlandi).
Future<T?> openFormPanel<T>(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
  bool asSheet = false,
}) {
  if (Breakpoints.isWide(context)) {
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: true,
      barrierLabel: context.l10n.close,
      barrierColor: Colors.black38,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (dialogContext, _, _) => Align(
        alignment: AlignmentDirectional.centerEnd,
        child: SizedBox(
          width: 520,
          height: double.infinity,
          child: Material(
            elevation: 16,
            color: Colors.white,
            shadowColor: const Color(0x660B1B3F),
            child: SafeArea(
              child: _PanelBody(title: title, builder: builder, fill: true),
            ),
          ),
        ),
      ),
      transitionBuilder: (context, animation, _, child) => SlideTransition(
        position: Tween(begin: const Offset(1, 0), end: Offset.zero).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
        ),
        child: child,
      ),
    );
  }
  // Telefonda forma pastki menyu ustidan butun ekranni egallaydi (iOS
  // modal oynasi kabi) — menyu joy olmaydi va chalg'itmaydi.
  if (asSheet) {
    return showModalBottomSheet<T>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(sheetContext).bottom,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.9,
          ),
          child: _PanelBody(title: title, builder: builder, showClose: false),
        ),
      ),
    );
  }
  return Navigator.of(context, rootNavigator: true).push<T>(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (pageContext) => Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(title),
          backgroundColor: Colors.white,
          centerTitle: true,
        ),
        body: _FormFill(child: SafeArea(top: false, child: builder(pageContext))),
      ),
    ),
  );
}

class _PanelBody extends StatelessWidget {
  const _PanelBody({
    required this.title,
    required this.builder,
    this.showClose = true,
    this.fill = false,
  });

  final String title;
  final WidgetBuilder builder;
  final bool showClose;

  /// Panel butun balandlikda — forma ham to'ldiradi, tugma pastda.
  final bool fill;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(20, showClose ? 10 : 0, 8, 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              if (showClose)
                IconButton(
                  tooltip: context.l10n.close,
                  onPressed: () => Navigator.of(context).pop(),
                  style: IconButton.styleFrom(backgroundColor: AppColors.fill),
                  icon: const Icon(Icons.close_rounded, color: AppColors.ink2),
                ),
            ],
          ),
        ),
        const Divider(),
        if (fill)
          Expanded(child: _FormFill(child: Builder(builder: builder)))
        else
          Flexible(child: builder(context)),
      ],
    );
  }
}

/// Forma butun balandlikni egallagan joyda (to'liq ekran, yon panel).
class _FormFill extends InheritedWidget {
  const _FormFill({required super.child});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_FormFill>() != null;

  @override
  bool updateShouldNotify(_FormFill oldWidget) => false;
}

/// Forma qobig'i: maydonlar aylantiriladi, asosiy tugma pastda butun
/// kenglikda turadi.
class FormScaffold extends StatelessWidget {
  const FormScaffold({
    super.key,
    required this.formKey,
    required this.children,
    required this.saveLabel,
    required this.onSave,
    required this.submitting,
    this.canSave = true,
    this.footer,
    this.onChanged,
  });

  final GlobalKey<FormState> formKey;

  /// Har qanday maydon o'zgarganda chaqiriladi. Odatda
  /// [FormSubmitMixin.resetIdempotencyKey] — o'zgargan ma'lumot eski
  /// `Idempotency-Key` bilan yuborilmasin.
  final VoidCallback? onChanged;
  final List<Widget> children;
  final String saveLabel;
  final VoidCallback onSave;
  final bool submitting;

  /// Qoldiqdan oshsa `false` — "Saqlash" o'chadi.
  final bool canSave;

  /// Tugma ustidagi qism (masalan, jami summa).
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    // To'liq ekran yoki yon panelda — maydonlar joyni to'ldiradi, "Saqlash"
    // ekranning pastida turadi (TZ). Pastdan chiqadigan oynada — kontent
    // balandligida.
    final fill = _FormFill.of(context);
    final fields = ListView(
      shrinkWrap: !fill,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
      children: [
        for (final child in children)
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: child,
          ),
      ],
    );
    return Form(
      key: formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      onChanged: onChanged,
      child: Column(
        mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
        children: [
          if (fill) Expanded(child: fields) else Flexible(child: fields),
          DecoratedBox(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AppColors.separator)),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (footer != null) ...[footer!, const SizedBox(height: 12)],
                  SaveButton(
                    label: saveLabel,
                    loading: submitting,
                    onPressed: canSave ? onSave : null,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Asosiy tugma. So'rov ketayotganda o'chiq turadi va yuklanish belgisi
/// aylanadi.
class SaveButton extends StatelessWidget {
  const SaveButton({
    super.key,
    required this.label,
    required this.loading,
    required this.onPressed,
  });

  final String label;
  final bool loading;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: loading ? null : onPressed,
        child: loading
            ? Semantics(
                label: context.l10n.saving,
                child: const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2.5),
                ),
              )
            : Text(label),
      ),
    );
  }
}

/// Forma yuborish mantig'i:
///
/// * har bir "Saqlash" uchun yangi UUID — `Idempotency-Key`;
/// * tarmoq xatosidan keyin qayta urinishda xuddi shu kalit yuboriladi,
///   server yozuvni ikkinchi marta yaratmaydi;
/// * server javob bergan bo'lsa (xato bo'lsa ham) kalit yangilanadi;
/// * 422/409 xatolar maydon ostida, qolganlari snackbar orqali.
mixin FormSubmitMixin<W extends StatefulWidget> on State<W> {
  bool submitting = false;
  Map<String, String> serverErrors = const {};
  String? _idempotencyKey;
  Object? _lastFingerprint;

  /// Formada ko'rsatilgan maydonlar — qolgan server xatolari snackbar
  /// orqali chiqadi (xato yo'qolib qolmasin).
  final Set<String> _shownFields = {};

  /// Maydonning server xatosi (masalan, `kg` → "Qoldiq yetarli emas").
  String? serverError(String field) {
    _shownFields.add(field);
    return serverErrors[field];
  }

  /// Foydalanuvchi maydonni o'zgartirsa, uning server xatosi olib tashlanadi.
  void clearServerError(String field) {
    if (!serverErrors.containsKey(field)) return;
    setState(() => serverErrors = {...serverErrors}..remove(field));
  }

  /// Ma'lumot o'zgardi — keyingi "Saqlash" yangi kalit bilan ketadi.
  /// Aks holda tarmoq xatosidan keyin tahrirlangan forma eski kalit bilan
  /// yuborilib, server eski javobni qaytarardi (yangi ma'lumot yo'qolardi).
  void resetIdempotencyKey() => _idempotencyKey = null;

  /// Hozirgi kalit (testlar uchun).
  @visibleForTesting
  String? get pendingIdempotencyKey => _idempotencyKey;

  /// [action] muvaffaqiyatli bo'lsa `true`.
  ///
  /// [fingerprint] — yuboriladigan ma'lumotning izi (Form.onChanged
  /// ko'rmaydigan holatlar uchun, masalan sotuv qatorlari). Oldingi
  /// urinishdagidan farq qilsa, yangi kalit olinadi.
  Future<bool> submit(
    Future<void> Function(String idempotencyKey) action, {
    String? successMessage,
    bool popOnSuccess = true,
    Object? Function()? fingerprint,
  }) async {
    if (submitting) return false;
    if (fingerprint != null) {
      final current = fingerprint();
      if (current != _lastFingerprint) _idempotencyKey = null;
      _lastFingerprint = current;
    }
    final l10n = context.l10n;
    setState(() {
      submitting = true;
      serverErrors = const {};
    });
    final key = _idempotencyKey ??= const Uuid().v4();
    try {
      await action(key);
      _idempotencyKey = null;
      if (!mounted) return true;
      showMessage(successMessage ?? l10n.saved);
      if (popOnSuccess) Navigator.of(context).pop(true);
      return true;
    } on NetworkFailure {
      // Kalit saqlanadi — qayta urinish xuddi shu kalit bilan ketadi.
      showMessage(
        l10n.errorNoInternet,
        isError: true,
        actionLabel: l10n.retry,
        onAction: () {
          if (!mounted) return;
          unawaited(
            submit(
              action,
              successMessage: successMessage,
              popOnSuccess: popOnSuccess,
              fingerprint: fingerprint,
            ),
          );
        },
      );
      return false;
    } on ValidationFailure catch (f) {
      _idempotencyKey = null;
      if (f.fieldErrors.isEmpty || !mounted) {
        showMessage(f.message, isError: true);
      } else {
        _shownFields.clear();
        setState(() => serverErrors = f.fieldErrors);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final hidden = f.fieldErrors.keys.where((k) => !_shownFields.contains(k));
          if (hidden.isNotEmpty) showMessage(f.message, isError: true);
        });
      }
      return false;
    } on ApiFailure catch (f) {
      _idempotencyKey = null;
      showMessage(failureText(l10n, f), isError: true);
      return false;
    } finally {
      if (mounted) setState(() => submitting = false);
    }
  }
}
