import 'package:flutter/services.dart';

import '../domain/enums.dart';

/// Raqam va sanalarni TZ dagi ko'rinishda yozish:
/// `1 250 000 so'm`, `$1 250,00`, `12,5 kg`, `14.12.2026`.
///
/// Guruhlash uchun bo'linmas bo'sh joy (U+00A0) ishlatiladi — raqam qator
/// oxirida bo'linib ketmaydi.
abstract final class Fmt {
  static const String _nbsp = ' ';

  /// Butun son, guruhlangan: `1 250 000`.
  static String integer(num value) {
    final negative = value < 0;
    final digits = value.abs().round().toString();
    final buf = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buf.write(_nbsp);
      buf.write(digits[i]);
    }
    return negative ? '−$buf' : buf.toString();
  }

  /// Kasr son: [maxDecimals] gacha, oxirgi nollar olib tashlanadi,
  /// [fixed] bo'lsa aniq shuncha xona: `1 250,00`.
  static String decimal(num value, {int maxDecimals = 2, bool fixed = false}) {
    final negative = value < 0;
    final abs = value.abs();
    var fixedStr = abs.toStringAsFixed(maxDecimals);
    if (!fixed && fixedStr.contains('.')) {
      fixedStr = fixedStr.replaceFirst(RegExp(r'0+$'), '');
      fixedStr = fixedStr.replaceFirst(RegExp(r'\.$'), '');
    }
    final parts = fixedStr.split('.');
    final intPart = integer(int.parse(parts[0]));
    final result = parts.length > 1 ? '$intPart,${parts[1]}' : intPart;
    return negative ? '−$result' : result;
  }

  /// `1 250 000 so'm`
  static String uzs(num value) => "${integer(value)}${_nbsp}so'm";

  /// `$1 250,00`
  static String usd(num value) {
    final s = decimal(value.abs(), fixed: true);
    return value < 0 ? '−\$$s' : '\$$s';
  }

  static String money(num value, Currency currency) =>
      currency == Currency.usd ? usd(value) : uzs(value);

  /// `12,5 kg`
  static String kg(num value) => '${decimal(value)}${_nbsp}kg';

  /// `50 dona`
  static String pcs(num value) => '${integer(value)}${_nbsp}dona';

  /// `14.12.2026`
  static String date(DateTime d) =>
      '${_two(d.day)}.${_two(d.month)}.${d.year}';

  /// `14.12.2026 21:57`
  static String dateTime(DateTime d) {
    final local = d.toLocal();
    return '${date(local)} ${_two(local.hour)}:${_two(local.minute)}';
  }

  static String _two(int v) => v.toString().padLeft(2, '0');

  /// Foydalanuvchi kiritgan raqamni o'qiydi: bo'sh joylar olib tashlanadi,
  /// vergul ham, nuqta ham kasr ajratgich sifatida qabul qilinadi.
  static double? parse(String? text) {
    if (text == null) return null;
    final cleaned = text
        .replaceAll(RegExp(r'[\s ]'), '')
        .replaceAll(',', '.');
    if (cleaned.isEmpty) return null;
    return double.tryParse(cleaned);
  }

  /// Butun sonni o'qiydi.
  static int? parseInt(String? text) {
    final v = parse(text);
    if (v == null || v != v.roundToDouble()) return null;
    return v.round();
  }

  /// Formaga boshlang'ich qiymat yozish uchun: guruhsiz emas, guruhlangan.
  static String editable(num? value, {int maxDecimals = 2}) {
    if (value == null) return '';
    return decimal(value, maxDecimals: maxDecimals).replaceAll(_nbsp, ' ');
  }
}

/// Raqam maydonida yozish paytida guruhlaydi: `1250000` → `1 250 000`.
/// [decimals] > 0 bo'lsa vergul bilan kasr qism ruxsat etiladi.
class GroupedNumberFormatter extends TextInputFormatter {
  GroupedNumberFormatter({this.decimals = 0});

  final int decimals;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text.replaceAll(RegExp(r'[\s ]'), '');
    text = text.replaceAll('.', ',');
    final allowed = decimals > 0 ? RegExp(r'^\d*(,\d*)?$') : RegExp(r'^\d*$');
    if (!allowed.hasMatch(text)) return oldValue;

    final parts = text.split(',');
    if (parts.length > 1 && parts[1].length > decimals) return oldValue;

    final intDigits = parts[0];
    final buf = StringBuffer();
    for (var i = 0; i < intDigits.length; i++) {
      if (i > 0 && (intDigits.length - i) % 3 == 0) buf.write(' ');
      buf.write(intDigits[i]);
    }
    final formatted = parts.length > 1 ? '$buf,${parts[1]}' : buf.toString();

    // Kursor o'rnini saqlash: o'rtadagi raqam tuzatilganda kursor oxiriga
    // sakramasin. Kursorgacha nechta belgi (raqam/vergul) bo'lsa, yangi
    // matnda ham shuncha belgidan keyin qo'yiladi.
    final cursor = newValue.selection.end.clamp(0, newValue.text.length);
    final before = newValue.text
        .substring(0, cursor)
        .replaceAll(RegExp(r'[\s ]'), '')
        .length;
    var offset = 0;
    var seen = 0;
    while (offset < formatted.length && seen < before) {
      if (formatted[offset] != ' ') seen++;
      offset++;
    }
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: offset),
    );
  }
}
