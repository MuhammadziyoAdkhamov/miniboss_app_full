import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/domain/enums.dart';
import '../../core/network/json.dart';
import '../../core/network/json_keys.dart';

part 'warehouse_models.freezed.dart';
part 'warehouse_models.g.dart';

/// Xomashyo lotı (masalan, "Paxta interlok, qora, 120 kg").
@Freezed(toJson: false)
abstract class RawMaterial with _$RawMaterial {
  const RawMaterial._();

  const factory RawMaterial({
    @JsonKey(fromJson: jInt) required int id,
    @JsonKey(name: 'filial_id', fromJson: jInt) required int branchId,
    @JsonKey(fromJson: jString) required String name,
    @JsonKey(fromJson: jStringN) required String? color,
    @JsonKey(name: 'weight_kg', fromJson: jDouble) required double totalKg,
    @JsonKey(name: 'remaining_kg', fromJson: jDouble)
    required double remainingKg,
    @JsonKey(name: 'price_per_kg', fromJson: jDouble)
    required double pricePerKg,
    @JsonKey(fromJson: jCurrency) required Currency currency,
    @JsonKey(fromJson: jDate) required DateTime date,
    @JsonKey(fromJson: jStringN) required String? note,

    /// Dollarda kiritilgan bo'lsa — o'sha sanadagi kurs.
    @JsonKey(fromJson: jDoubleN) double? rate,

    /// Jami qiymat so'mda (kg × narx × kurs).
    @JsonKey(name: 'total_uzs', fromJson: jDouble) @Default(0) double totalUzs,
  }) = _RawMaterial;

  factory RawMaterial.fromJson(Map<String, dynamic> json) =>
      _$RawMaterialFromJson(json);

  String get title => color == null ? name : '$name, $color';
}

/// Xomashyo qo'shish/tahrirlash so'rovi.
@Freezed(fromJson: false, toJson: false)
abstract class RawMaterialInput with _$RawMaterialInput {
  const RawMaterialInput._();

  const factory RawMaterialInput({
    required int branchId,
    required String name,
    required String? color,
    required double kg,
    required double pricePerKg,
    required Currency currency,
    required DateTime date,
    required String? note,
  }) = _RawMaterialInput;

  Map<String, Object?> toJson() => {
        'filial_id': branchId,
        'name': name,
        'color': color,
        'weight_kg': kg,
        'price_per_kg': pricePerKg,
        'currency': currency.wire,
        'date': dateOnly(date),
        'note': note,
      };
}

/// Xarajat.
@Freezed(toJson: false)
abstract class Expense with _$Expense {
  const factory Expense({
    @JsonKey(fromJson: jInt) required int id,
    @JsonKey(name: 'filial_id', fromJson: jInt) required int branchId,
    @JsonKey(fromJson: jString) required String name,
    @JsonKey(fromJson: jDouble) required double amount,
    @JsonKey(fromJson: jCurrency) required Currency currency,
    @JsonKey(name: 'amount_uzs', fromJson: jDouble) required double amountUzs,
    @JsonKey(fromJson: jDate) required DateTime date,
    @JsonKey(fromJson: jStringN) required String? note,
  }) = _Expense;

  factory Expense.fromJson(Map<String, dynamic> json) =>
      _$ExpenseFromJson(json);
}

@Freezed(fromJson: false, toJson: false)
abstract class ExpenseInput with _$ExpenseInput {
  const ExpenseInput._();

  const factory ExpenseInput({
    required int branchId,
    required String name,
    required double amount,
    required Currency currency,
    required DateTime date,
    required String? note,
  }) = _ExpenseInput;

  Map<String, Object?> toJson() => {
        'filial_id': branchId,
        'name': name,
        'amount': amount,
        'currency': currency.wire,
        'date': dateOnly(date),
        'note': note,
      };
}

/// Valyuta kursi.
@Freezed(toJson: false)
abstract class CurrencyRate with _$CurrencyRate {
  const factory CurrencyRate({
    @JsonKey(fromJson: jDate) required DateTime date,
    @JsonKey(name: 'usd_uzs', fromJson: jDouble) required double usdToUzs,
  }) = _CurrencyRate;

  factory CurrencyRate.fromJson(Map<String, dynamic> json) =>
      _$CurrencyRateFromJson(json);
}

/// Tayyor mahsulot qoldig'i (model bo'yicha).
@Freezed(toJson: false)
abstract class FinishedStock with _$FinishedStock {
  const factory FinishedStock({
    @JsonKey(name: 'model_id', fromJson: jInt) required int modelId,
    @JsonKey(name: 'model_name', fromJson: jString) required String modelName,
    @JsonKey(name: 'thumb_url', fromJson: jMediaUrl) required String? imageUrl,
    @JsonKey(fromJson: jInt) required int qty,
  }) = _FinishedStock;

  factory FinishedStock.fromJson(Map<String, dynamic> json) =>
      _$FinishedStockFromJson(json);
}

/// Ombor harakati sababi.
enum MoveReason {
  /// Upakovkadan kirim.
  production,

  /// Sotuv (chiqim).
  sale,

  /// Sotuv bekor qilindi (qaytdi).
  saleCancel,
  other;

  static MoveReason fromWire(String v) => switch (v) {
        'production' => production,
        'sale' => sale,
        'sale_cancel' => saleCancel,
        _ => other,
      };
}

MoveReason _reason(Object? v) => MoveReason.fromWire(asString(v));

/// Tayyor mahsulot harakati.
@Freezed(toJson: false)
abstract class StockMovement with _$StockMovement {
  const StockMovement._();

  const factory StockMovement({
    @JsonKey(fromJson: jInt) required int id,
    @JsonKey(fromJson: jDate) required DateTime date,

    /// Kirim musbat, chiqim manfiy.
    @JsonKey(name: 'qty_delta', fromJson: jInt) required int qtyDelta,
    @JsonKey(fromJson: _reason) required MoveReason reason,

    /// Partiya yoki sotuv raqami.
    @JsonKey(name: 'ref_id', fromJson: jIntN) required int? refId,
    @JsonKey(name: 'filial_id', fromJson: jIntN) required int? branchId,
  }) = _StockMovement;

  factory StockMovement.fromJson(Map<String, dynamic> json) =>
      _$StockMovementFromJson(json);

  bool get isIncoming => qtyDelta > 0;
}
