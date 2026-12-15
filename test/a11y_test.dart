import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

/// TZ: bosish maydoni ≥ 48 px, tugmalar nomli, matn kontrasti yetarli.
void main() {
  for (final (who, phone) in [
    ('kirish', null),
    ('bosh manager', '90 000 00 01'),
    ('omborchi', '90 000 00 03'),
    ('sotuvchi', '90 000 00 04'),
  ]) {
    testWidgets('$who: tugmalar 48 px va nomli, kontrast yetarli', (tester) async {
      final handle = tester.ensureSemantics();
      await pumpApp(tester, login: phone);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      handle.dispose();
    });
  }
}
