import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// Kichik telefon (360 px): 16 px yozuvlar pastki menyuga sig'adi,
/// hech narsa chetdan chiqib ketmaydi (overflow testda xato beradi).
void main() {
  const small = Size(360, 760);
  for (final login in ['90 000 00 00', '90 000 00 01', '90 000 00 03', '90 000 00 04']) {
    testWidgets('360 px telefonda menyu sig\'adi — $login', (tester) async {
      await pumpApp(tester, login: login, size: small);
      expect(find.byType(NavigationBar), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
