import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:miniboss_tikuv_sexi/app.dart';
import 'package:miniboss_tikuv_sexi/core/auth/token_storage.dart';
import 'package:miniboss_tikuv_sexi/core/network/connectivity.dart';
import 'package:miniboss_tikuv_sexi/core/network/providers.dart';

import 'fake_backend.dart';

/// Telefon (400×800) yoki keng ekran (1280×800).
const phoneSize = Size(400, 800);
const wideSize = Size(1280, 800);

/// So'rovlar va animatsiyalar tugashi uchun.
Future<void> settle(WidgetTester tester, {int seconds = 2}) async {
  for (var i = 0; i < seconds * 4; i++) {
    await tester.pump(const Duration(milliseconds: 250));
  }
}

/// Ilovani soxta backend bilan ochadi. [login] — telefon raqami
/// (masalan, `11 000 00 00`); berilsa shu raqam bilan kiradi.
Future<void> pumpApp(
  WidgetTester tester, {
  String? login,
  Size size = phoneSize,
}) async {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        tokenStorageProvider.overrideWithValue(MemoryTokenStorage()),
        deviceConnectivityProvider.overrideWith((ref) => Stream.value(true)),
        httpAdapterProvider.overrideWithValue(FakeBackend()),
      ],
      child: const MiniBossApp(),
    ),
  );
  await settle(tester);
  if (login == null) return;

  await tester.enterText(find.byType(TextFormField).at(0), login);
  await tester.enterText(find.byType(TextFormField).at(1), FakeBackend.password);
  await tester.tap(find.text('Kirish'));
  await settle(tester, seconds: 3);
}
