// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RawMaterial _$RawMaterialFromJson(Map<String, dynamic> json) => _RawMaterial(
  id: jInt(json['id']),
  branchId: jInt(json['filial_id']),
  name: jString(json['name']),
  color: jStringN(json['color']),
  totalKg: jDouble(json['weight_kg']),
  remainingKg: jDouble(json['remaining_kg']),
  pricePerKg: jDouble(json['price_per_kg']),
  currency: jCurrency(json['currency']),
  date: jDate(json['date']),
  note: jStringN(json['note']),
  rate: jDoubleN(json['rate']),
  totalUzs: json['total_uzs'] == null ? 0 : jDouble(json['total_uzs']),
);

_Expense _$ExpenseFromJson(Map<String, dynamic> json) => _Expense(
  id: jInt(json['id']),
  branchId: jInt(json['filial_id']),
  name: jString(json['name']),
  amount: jDouble(json['amount']),
  currency: jCurrency(json['currency']),
  amountUzs: jDouble(json['amount_uzs']),
  date: jDate(json['date']),
  note: jStringN(json['note']),
);

_CurrencyRate _$CurrencyRateFromJson(Map<String, dynamic> json) =>
    _CurrencyRate(
      date: jDate(json['date']),
      usdToUzs: jDouble(json['usd_uzs']),
    );

_FinishedStock _$FinishedStockFromJson(Map<String, dynamic> json) =>
    _FinishedStock(
      modelId: jInt(json['model_id']),
      modelName: jString(json['model_name']),
      imageUrl: jMediaUrl(json['thumb_url']),
      qty: jInt(json['qty']),
    );

_StockMovement _$StockMovementFromJson(Map<String, dynamic> json) =>
    _StockMovement(
      id: jInt(json['id']),
      date: jDate(json['date']),
      qtyDelta: jInt(json['qty_delta']),
      reason: _reason(json['reason']),
      refId: jIntN(json['ref_id']),
      branchId: jIntN(json['filial_id']),
    );
