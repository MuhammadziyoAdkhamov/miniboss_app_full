import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/config/env.dart';
import '../../core/domain/enums.dart';
import '../../core/network/json.dart';
import '../../core/network/json_keys.dart';

part 'garment_models.freezed.dart';
part 'garment_models.g.dart';

/// Modeldagi bitta bosqich narxi.
@Freezed(toJson: false)
abstract class StagePrice with _$StagePrice {
  const StagePrice._();

  const factory StagePrice({
    @JsonKey(fromJson: jStage) required Stage stage,
    @JsonKey(fromJson: jBoolTrue) required bool enabled,
    @JsonKey(name: 'price_uzs', fromJson: jDouble) required double price,

    /// Shu bosqichga qo'shimcha xizmat (backend har bosqichda saqlaydi).
    @JsonKey(name: 'extra_uzs', fromJson: jDouble) @Default(0) double extra,
  }) = _StagePrice;

  factory StagePrice.fromJson(Map<String, dynamic> json) =>
      _$StagePriceFromJson(json);

  Map<String, Object?> toJson() => {
        'stage': stage.wire,
        'enabled': enabled,
        'price_uzs': price.round(),
        'extra_uzs': extra.round(),
      };
}

/// Kiyim modeli (masalan, "Tuyaqushcha").
///
/// `fromJson` qo'lda: qismlar `sort` bo'yicha tartiblanadi, qo'shimcha
/// xizmat bosqichlardan yig'iladi.
@Freezed(fromJson: false, toJson: false)
abstract class GarmentModel with _$GarmentModel {
  const GarmentModel._();

  const factory GarmentModel({
    required int id,
    required String name,
    required String? color,
    required String? imageUrl,
    required List<String> parts,
    required List<StagePrice> stages,
    required double dtfPrice,
    required double extraService,
    required bool isActive,
  }) = _GarmentModel;

  factory GarmentModel.fromJson(Map<String, dynamic> j) {
    final stages = asList(j['stages']).map(StagePrice.fromJson).toList();
    final parts = asList(j['parts'])
      ..sort((a, b) => asInt(a['sort']).compareTo(asInt(b['sort'])));
    // Ilovada qo'shimcha xizmat bitta maydon — yoqilgan bosqichlardagi
    // eng katta qiymat olinadi.
    final extra = stages
        .where((s) => s.enabled)
        .fold<double>(0, (m, s) => s.extra > m ? s.extra : m);
    return GarmentModel(
      id: asInt(j['id']),
      name: asString(j['name']),
      color: asStringOrNull(j['color']),
      imageUrl: Env.mediaUrl(
        asStringOrNull(j['thumb_url']) ?? asStringOrNull(j['photo_url']),
      ),
      parts: [for (final p in parts) asString(p['name'])],
      stages: stages,
      dtfPrice: asDouble(j['dtf_price_uzs']),
      extraService: extra,
      isActive: asBool(j['is_active'], fallback: true),
    );
  }

  String get title => color == null ? name : '$name, $color';

  StagePrice priceOf(Stage stage) => stages.firstWhere(
        (s) => s.stage == stage,
        orElse: () => StagePrice(stage: stage, enabled: false, price: 0),
      );

  /// Bitta dona uchun jami ish haqi (yoqilgan bosqichlar stavkalari).
  double get totalRate => [
        for (final s in stages)
          if (s.enabled)
            stageRate(
              price: s.price,
              extraService: extraService,
              dtf: s.stage == Stage.bichuv ? dtfPrice : 0,
            ),
      ].fold(0, (a, b) => a + b);
}

/// Bosqich stavkasi = narx + qo'shimcha xizmat (+ bichuvda DTF).
///
/// Bu faqat formada ko'rsatish uchun. Haqiqiy summani server hisoblaydi.
double stageRate({
  required double price,
  required double extraService,
  double dtf = 0,
}) =>
    price + extraService + dtf;

@Freezed(fromJson: false, toJson: false)
abstract class GarmentModelInput with _$GarmentModelInput {
  const GarmentModelInput._();

  const factory GarmentModelInput({
    required String name,
    required String? color,
    required List<String> parts,
    required List<StagePrice> stages,
    required double dtfPrice,
    required double extraService,
  }) = _GarmentModelInput;

  /// Qo'shimcha xizmat har bir bosqichning `extra_uzs` iga yoziladi.
  Map<String, Object?> toJson() => {
        'name': name,
        'color': color,
        'parts': [
          for (var i = 0; i < parts.length; i++) {'name': parts[i], 'sort': i},
        ],
        'stages': [
          for (final s in stages) s.copyWith(extra: extraService).toJson(),
        ],
        'dtf_price_uzs': dtfPrice.round(),
      };
}
