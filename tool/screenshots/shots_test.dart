// Ekran rasmlari: `flutter test tool/screenshots/shots_test.dart
//   --dart-define=SHOTS_DIR=<papka>`
//
// Ilovani demo backend bilan ochadi, haqiqiy shriftlar (Inter, Material
// Icons) va soyalar bilan har bir rol/ekranni PNG ga saqlaydi. Dizaynni
// ko'z bilan tekshirish uchun; oddiy `flutter test` ga kirmaydi.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:miniboss_tikuv_sexi/app.dart';
import 'package:miniboss_tikuv_sexi/core/auth/token_storage.dart';
import 'package:miniboss_tikuv_sexi/core/network/connectivity.dart';
import 'package:miniboss_tikuv_sexi/core/network/providers.dart';
import 'package:miniboss_tikuv_sexi/routing/app_router.dart';

import 'demo_backend.dart';

const _outDir = String.fromEnvironment('SHOTS_DIR', defaultValue: 'build/shots');
const phone = Size(390, 844);
const tablet = Size(1180, 820);
final _boundary = GlobalKey();

Future<void> _loadFonts() async {
  Future<void> family(String name, List<String> files) async {
    final loader = FontLoader(name);
    for (final f in files) {
      loader.addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
    }
    await loader.load();
  }

  const weights = ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold'];
  await family('Inter', [for (final w in weights) 'assets/fonts/Inter-$w.ttf']);
  final sdk = Platform.environment['FLUTTER_ROOT'] ??
      File(Platform.resolvedExecutable).parent.parent.parent.parent.parent.parent.path;
  final fonts = '$sdk/bin/cache/artifacts/material_fonts';
  await family('MaterialIcons', ['$fonts/materialicons-regular.otf']);
  await family('Roboto', ['$fonts/roboto-regular.ttf', '$fonts/roboto-medium.ttf', '$fonts/roboto-bold.ttf']);
}

Future<void> _settle(WidgetTester tester, {int frames = 12}) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<void> _open(WidgetTester tester, {String? login, Size size = phone}) async {
  tester.view.physicalSize = size * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _boundary,
      child: ProviderScope(
        retry: (_, _) => null,
        overrides: [
          tokenStorageProvider.overrideWithValue(MemoryTokenStorage()),
          deviceConnectivityProvider.overrideWith((ref) => Stream.value(true)),
          httpAdapterProvider.overrideWithValue(DemoBackend()),
        ],
        child: const MiniBossApp(),
      ),
    ),
  );
  await _settle(tester);
  if (login == null) return;
  await tester.enterText(find.byType(TextFormField).at(0), login);
  await tester.enterText(find.byType(TextFormField).at(1), DemoBackend.password);
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await _settle(tester, frames: 15);
}

Future<void> _go(WidgetTester tester, String path) async {
  final container = ProviderScope.containerOf(tester.element(find.byType(MiniBossApp)));
  container.read(routerProvider).go(path);
  await _settle(tester, frames: 15);
}

Future<void> _snap(WidgetTester tester, String name) async {
  final boundary = _boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 1);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('$_outDir/$name.png')..createSync(recursive: true);
    file.writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

/// Soyalar faqat shu test ichida yoqiladi (test oxirida tiklanishi shart).
void _shot(String name, Future<void> Function(WidgetTester) body) {
  testWidgets(name, (tester) async {
    debugDisableShadows = false;
    try {
      await body(tester);
    } finally {
      debugDisableShadows = true;
    }
  });
}

void main() {
  setUpAll(_loadFonts);

  _shot('01 login', (tester) async {
    await _open(tester);
    await _snap(tester, '01_login');
  });

  final screens = <(String, String, String, Size)>[
    ('02_boss_stats', '110000000', '/stats', phone),
    ('03_boss_production', '110000000', '/production', phone),
    ('04_boss_batch', '110000000', '/production/3', phone),
    ('05_boss_warehouse', '110000000', '/warehouse', phone),
    ('06_boss_workers', '110000000', '/workers', phone),
    ('07_boss_models', '110000000', '/models', phone),
    ('08_boss_payroll', '110000000', '/payroll', phone),
    ('09_boss_sales', '110000000', '/sales', phone),
    ('10_boss_users', '110000000', '/users', phone),
    ('11_boss_activity', '110000000', '/activity', phone),
    ('12_manager_production', '110000001', '/production', phone),
    ('13_store_home', '110000003', '/home', phone),
    ('14_store_materials', '110000003', '/materials', phone),
    ('15_store_expenses', '110000003', '/expenses', phone),
    ('16_store_finished', '110000003', '/finished', phone),
    ('17_seller_sales', '110000004', '/sales', phone),
    ('18_seller_stock', '110000004', '/stock', phone),
    ('19_seller_customers', '110000004', '/customers', phone),
    ('20_seller_wizard', '110000004', '/sales/new', phone),
    ('21_tablet_stats', '110000000', '/stats', tablet),
    ('22_tablet_production', '110000001', '/production', tablet),
    ('23_tablet_batch', '110000001', '/production/3', tablet),
  ];
  for (final (name, login, path, size) in screens) {
    _shot(name, (tester) async {
      await _open(tester, login: login, size: size);
      await _go(tester, path);
      await _snap(tester, name);
    });
  }

  // Formalar va oynalar: ekranni ochib, ko'rsatilgan matnli tugmani bosadi.
  final taps = <(String, String, String, List<String>)>[
    ('30_form_material', '110000003', '/materials', ['Xomashyo qo\'shish']),
    ('31_form_expense', '110000003', '/home', ['Xarajat qo\'shish']),
    ('32_form_batch', '110000001', '/production', ['Yangi partiya']),
    ('33_sheet_stage_done', '110000001', '/production/3', ['Bajarildi']),
    ('34_sheet_actions', '110000003', '/materials', ['Interlok, qora']),
    ('35_dialog_delete', '110000003', '/materials', ['Interlok, qora', "O'chirish"]),
    ('36_more_menu', '110000000', '/stats', ['Yana']),
    ('37_form_worker', '110000001', '/workers', ['Yangi hodim']),
    ('38_form_model', '110000001', '/models', ['Yangi model']),
    ('39_wizard_lines', '110000004', '/sales/new', ["Akmal Chorsu do'koni", 'Keyingi']),
  ];
  for (final (name, login, path, labels) in taps) {
    _shot(name, (tester) async {
      await _open(tester, login: login, size: phone);
      await _go(tester, path);
      for (final label in labels) {
        final target = find.text(label);
        if (target.evaluate().isEmpty) break;
        await tester.tap(target.first, warnIfMissed: false);
        await _settle(tester, frames: 10);
      }
      await _snap(tester, name);
    });
  }
}
