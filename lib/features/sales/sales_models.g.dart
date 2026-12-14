// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SellerStock _$SellerStockFromJson(Map<String, dynamic> json) => _SellerStock(
  modelId: jInt(json['model_id']),
  modelName: jString(json['model_name']),
  imageUrl: jMediaUrl(json['thumb_url']),
  qty: jInt(json['qty']),
  price: jDoubleN(json['price']),
  currency: jCurrency(json['currency']),
);

_Customer _$CustomerFromJson(Map<String, dynamic> json) => _Customer(
  id: jInt(json['id']),
  name: jString(json['full_name']),
  phone: jStringN(json['phone']),
);

_SaleItem _$SaleItemFromJson(Map<String, dynamic> json) => _SaleItem(
  modelId: jInt(json['model_id']),
  modelName: jString(json['model_name']),
  qty: jInt(json['qty']),
  price: jDouble(json['price']),
  currency: jCurrency(json['currency']),
  amountUzs: jDouble(json['amount_uzs']),
);

_Sale _$SaleFromJson(Map<String, dynamic> json) => _Sale(
  id: jInt(json['id']),
  date: jDate(json['date']),
  customerId: jInt(json['client_id']),
  customerName: jString(json['client_name']),
  items: _readSaleItems(json['items']),
  totalUzs: jDouble(json['total_uzs']),
  isCancelled: _cancelled(json['status']),
);
