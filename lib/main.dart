import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'app.dart';

/// Ishga tushirish:
///
/// ```sh
/// # Mock server bilan (backend kerak emas)
/// flutter run
///
/// # Staging backend bilan
/// flutter run --dart-define=API_URL=https://staging.example.uz/api
/// ```
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Kutilmagan xatolar jim yo'qolmasin.
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    debugPrint('Kutilmagan xato: $error\n$stack');
    return true;
  };

  // Web'da chiroyli URL: /production/12 (# siz).
  usePathUrlStrategy();

  runApp(
    ProviderScope(
      // Xato bo'lsa avtomatik qayta urinmaydi — foydalanuvchi "Qayta urinish"
      // tugmasini bosadi.
      retry: (_, _) => null,
      child: const MiniBossApp(),
    ),
  );
}
