// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'garment_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StagePrice _$StagePriceFromJson(Map<String, dynamic> json) => _StagePrice(
  stage: jStage(json['stage']),
  enabled: jBoolTrue(json['enabled']),
  price: jDouble(json['price_uzs']),
  extra: json['extra_uzs'] == null ? 0 : jDouble(json['extra_uzs']),
);
