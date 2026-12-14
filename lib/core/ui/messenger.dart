import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../network/api_failure.dart';
import 'theme.dart';

/// Ilova darajasidagi ScaffoldMessenger — await dan keyin ham context
/// ishlatmasdan xabar chiqarish uchun.
final rootMessengerKey = GlobalKey<ScaffoldMessengerState>();

/// Qisqa xabar (snackbar).
void showMessage(
  String text, {
  bool isError = false,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final messenger = rootMessengerKey.currentState;
  if (messenger == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(text),
        backgroundColor: isError ? AppTheme.danger : null,
        duration: Duration(seconds: actionLabel != null ? 6 : 3),
        action: actionLabel == null || onAction == null
            ? null
            : SnackBarAction(
                label: actionLabel,
                textColor: Colors.white,
                onPressed: onAction,
              ),
      ),
    );
}

/// Xatoni foydalanuvchi tiliga o'giradi.
String failureText(AppLocalizations l10n, Object error) {
  return switch (error) {
    NetworkFailure() => l10n.errorNoInternet,
    ForbiddenFailure() => l10n.errorForbidden,
    RateLimitedFailure() => l10n.errorRateLimited,
    ServerFailure() => l10n.errorServer,
    ApiFailure(:final message) => message,
    _ => l10n.errorUnknown,
  };
}
