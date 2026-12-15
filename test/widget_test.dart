import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:miniboss_tikuv_sexi/core/ui/widgets/form_panel.dart';
import 'package:miniboss_tikuv_sexi/core/ui/widgets/section_scaffold.dart';
import 'package:miniboss_tikuv_sexi/core/domain/enums.dart';
import 'package:miniboss_tikuv_sexi/features/production/batch_screen.dart';
import 'package:miniboss_tikuv_sexi/features/production/production_models.dart';
import 'package:miniboss_tikuv_sexi/l10n/app_localizations.dart';

import 'helpers.dart';

/// Widget testlar: forma tekshiruvlari, rolga qarab menyu, ko'rish rejimi.
void main() {
  group('Kirish formasi', () {
    testWidgets("bo'sh maydonlar — 'To'ldiring'", (tester) async {
      await pumpApp(tester);
      await tester.tap(find.text('Kirish'));
      await tester.pump();
      expect(find.text("To'ldiring"), findsNWidgets(2));
    });

    testWidgets("noto'g'ri parol — xabar chiqadi", (tester) async {
      await pumpApp(tester);
      await tester.enterText(find.byType(TextFormField).at(0), '11 000 00 04');
      await tester.enterText(find.byType(TextFormField).at(1), 'xato-parol');
      await tester.tap(find.text('Kirish'));
      await settle(tester);
      expect(find.text("Login yoki parol noto'g'ri"), findsOneWidget);
    });
  });

  group('Rolga qarab menyu', () {
    testWidgets('sotuvchi faqat Sotuv, Zaxira va Mijozlarni ko\'radi', (tester) async {
      await pumpApp(tester, login: '11 000 00 04');
      final nav = find.byType(NavigationBar);
      expect(nav, findsOneWidget);
      expect(find.descendant(of: nav, matching: find.text('Sotuv')), findsOneWidget);
      // Pastki menyuda qisqa nom; to'liq nom — tooltip va sarlavhada.
      expect(find.descendant(of: nav, matching: find.text('Zaxira')), findsOneWidget);
      expect(find.byTooltip('Zaxiram va narxlar'), findsOneWidget);
      expect(find.descendant(of: nav, matching: find.text('Mijozlar')), findsOneWidget);
      expect(find.text('Hodimlar'), findsNothing);
      expect(find.text('Statistika'), findsNothing);
    });

    testWidgets('boshliq: telefonda 4 ta bo\'lim + "Yana"', (tester) async {
      await pumpApp(tester, login: '11 000 00 00');
      final nav = find.byType(NavigationBar);
      expect(find.descendant(of: nav, matching: find.text('Statistika')), findsOneWidget);
      expect(find.descendant(of: nav, matching: find.text('Yana')), findsOneWidget);
      await tester.tap(find.descendant(of: nav, matching: find.text('Yana')));
      await settle(tester, seconds: 1);
      expect(find.text('Foydalanuvchilar'), findsOneWidget);
      expect(find.text('Faoliyat lentasi'), findsOneWidget);
    });

    testWidgets('keng ekranda chapda NavigationRail', (tester) async {
      await pumpApp(tester, login: '11 000 00 03', size: wideSize);
      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
    });
  });

  group("Ko'rish rejimi", () {
    testWidgets("bosh manager 2-filialni tanlasa — 'Faqat ko'rish', qo'shish yo'q",
        (tester) async {
      await pumpApp(tester, login: '11 000 00 01');
      expect(find.text('Yangi partiya'), findsWidgets);
      expect(find.byType(ViewOnlyBanner), findsNothing);

      await tester.tap(find.byType(BranchPicker));
      await settle(tester, seconds: 1);
      await tester.tap(find.text('2-filial').last);
      await settle(tester);

      expect(find.byType(ViewOnlyBanner), findsOneWidget);
      expect(find.text("Faqat ko'rish"), findsOneWidget);
      expect(find.byType(FloatingActionButton), findsNothing);
    });
  });

  group('Tannarx kartasi', () {
    testWidgets("tor telefonda (360) katta summalar bilan sig'adi", (tester) async {
      tester.view.physicalSize = const Size(360, 900) * 2;
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      const big = 123456789.0;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('uz'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: BatchCostCard(
                onOverhead: () {},
                cost: const BatchCost(
                  materialTotal: big,
                  cutQty: 1000,
                  materialUnit: big,
                  stages: [
                    StageCost(stage: Stage.upakovka, qty: 99999, amount: big, unit: 999999),
                  ],
                  wagesUnit: big,
                  productionUnit: big,
                  overheadUnit: big,
                  unitCost: big,
                  producedQty: 99999,
                  soldQty: 99999,
                  availableQty: 99999,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(find.text('Qo\'shimcha xarajat'), findsWidgets);
    });
  });

  group('Partiya formasi', () {
    testWidgets("kg qoldiqdan oshsa — maydon ostida qoldiq, 'Saqlash' o'chadi",
        (tester) async {
      await pumpApp(tester, login: '11 000 00 02');
      await tester.tap(find.byType(FloatingActionButton));
      await settle(tester);

      await tester.tap(find.text('Xomashyo loti *'));
      await settle(tester, seconds: 1);
      await tester.tap(find.byType(ListTile).first);
      await settle(tester, seconds: 1);

      await tester.enterText(find.widgetWithText(TextFormField, 'Kg *'), '99999');
      await tester.pump();

      expect(find.textContaining('Qoldiq:'), findsWidgets);
      final save = tester.widget<FilledButton>(
        find.descendant(of: find.byType(SaveButton), matching: find.byType(FilledButton)),
      );
      expect(save.onPressed, isNull);
    });
  });
}
