/// Ilovadagi umumiy enumlar. JSON da `wire` qiymati yuboriladi.
library;

enum Role {
  boss('boss'),
  headManager('head_manager'),
  assistantManager('assistant_manager'),
  storekeeper('storekeeper'),
  seller('seller');

  const Role(this.wire);
  final String wire;

  static Role fromWire(String v) =>
      values.firstWhere((r) => r.wire == v, orElse: () => Role.seller);

  /// Rol filialga bog'langanmi (yaratishda filial so'raladimi).
  bool get needsBranch => this == assistantManager;
}

enum Currency {
  uzs('UZS'),
  usd('USD');

  const Currency(this.wire);
  final String wire;

  static Currency fromWire(String v) =>
      values.firstWhere((c) => c.wire == v, orElse: () => Currency.uzs);
}

/// 8 ta ishlab chiqarish bosqichi — tartib muhim.
enum Stage {
  bichuv('bichuv'),
  overlok('overlok'),
  tikuv('tikuv'),
  raspa('raspa'),
  chistka('chistka'),
  piston('piston'),
  dazmol('dazmol'),
  upakovka('upakovka');

  const Stage(this.wire);
  final String wire;

  static Stage fromWire(String v) =>
      values.firstWhere((s) => s.wire == v, orElse: () => Stage.bichuv);

  /// Bichuv va upakovka modelda o'chirib bo'lmaydi.
  bool get alwaysEnabled => this == bichuv || this == upakovka;

  /// Shu bosqichni bajaradigan lavozim.
  Position get position => Position.values[index];
}

/// 8 ta lavozim — har biri bitta bosqichga mos. Backend lavozimni bosqich
/// kodi bilan yuboradi (`bichuv`, `tikuv`...).
enum Position {
  bichuvchi('bichuv'),
  overlokchi('overlok'),
  tikuvchi('tikuv'),
  raspachi('raspa'),
  chistkachi('chistka'),
  pistonchi('piston'),
  dazmolchi('dazmol'),
  upakovkachi('upakovka');

  const Position(this.wire);
  final String wire;

  static Position fromWire(String v) =>
      values.firstWhere((p) => p.wire == v, orElse: () => Position.tikuvchi);

  Stage get stage => Stage.values[index];
}
