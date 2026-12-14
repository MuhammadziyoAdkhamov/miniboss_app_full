import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/domain/enums.dart';
import '../../core/network/json.dart';
import '../../core/network/json_keys.dart';

part 'sales_models.freezed.dart';
part 'sales_models.g.dart';

/// Sotuvchi zaxirasidagi model.
@Freezed(toJson: false)
abstract class SellerStock with _$SellerStock {
  const SellerStock._();

  const factory SellerStock({
    @JsonKey(name: 'model_id', fromJson: jInt) required int modelId,
    @JsonKey(name: 'model_name', fromJson: jString) required String modelName,
    @JsonKey(name: 'thumb_url', fromJson: jMediaUrl) required String? imageUrl,
    @JsonKey(fromJson: jInt) required int qty,

    /// Narx qo'yilmagan bo'lsa `null` — bunday modelni sotib bo'lmaydi.
    @JsonKey(fromJson: jDoubleN) required double? price,
    @JsonKey(fromJson: jCurrency) required Currency currency,
  }) = _SellerStock;

  factory SellerStock.fromJson(Map<String, dynamic> json) =>
      _$SellerStockFromJson(json);

  bool get hasPrice => price != null && price! > 0;
}

/// `ClientOut`.
@Freezed(toJson: false)
abstract class Customer with _$Customer {
  const factory Customer({
    @JsonKey(fromJson: jInt) required int id,
    @JsonKey(name: 'full_name', fromJson: jString) required String name,
    @JsonKey(fromJson: jStringN) required String? phone,
  }) = _Customer;

  factory Customer.fromJson(Map<String, dynamic> json) =>
      _$CustomerFromJson(json);
}

@Freezed(toJson: false)
abstract class SaleItem with _$SaleItem {
  const factory SaleItem({
    @JsonKey(name: 'model_id', fromJson: jInt) required int modelId,
    @JsonKey(name: 'model_name', fromJson: jString) required String modelName,
    @JsonKey(fromJson: jInt) required int qty,
    @JsonKey(fromJson: jDouble) required double price,
    @JsonKey(fromJson: jCurrency) required Currency currency,
    @JsonKey(name: 'amount_uzs', fromJson: jDouble) required double amountUzs,
  }) = _SaleItem;

  factory SaleItem.fromJson(Map<String, dynamic> json) =>
      _$SaleItemFromJson(json);
}

// `_items` emas: freezed ro'yxat maydonini ichkarida `_items` deb saqlaydi.
List<SaleItem> _readSaleItems(Object? v) =>
    asList(v).map(SaleItem.fromJson).toList();
bool _cancelled(Object? v) => asString(v) == 'cancelled';

@Freezed(toJson: false)
abstract class Sale with _$Sale {
  const Sale._();

  const factory Sale({
    @JsonKey(fromJson: jInt) required int id,
    @JsonKey(fromJson: jDate) required DateTime date,
    @JsonKey(name: 'client_id', fromJson: jInt) required int customerId,
    @JsonKey(name: 'client_name', fromJson: jString)
    required String customerName,
    @JsonKey(fromJson: _readSaleItems) required List<SaleItem> items,
    @JsonKey(name: 'total_uzs', fromJson: jDouble) required double totalUzs,
    @JsonKey(name: 'status', fromJson: _cancelled) required bool isCancelled,
  }) = _Sale;

  factory Sale.fromJson(Map<String, dynamic> json) => _$SaleFromJson(json);

  int get totalQty => items.fold(0, (a, b) => a + b.qty);
}

/// Sotuv qatori (yuborish uchun).
@Freezed(fromJson: false, toJson: false)
abstract class SaleLineInput with _$SaleLineInput {
  const SaleLineInput._();

  const factory SaleLineInput({
    required int modelId,
    required int qty,
    required double price,
    required Currency currency,
  }) = _SaleLineInput;

  Map<String, Object?> toJson() => {
        'model_id': modelId,
        'qty': qty,
        'price': price,
        'currency': currency.wire,
      };
}
