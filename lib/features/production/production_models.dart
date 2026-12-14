import 'package:freezed_annotation/freezed_annotation.dart';

import '../../core/domain/enums.dart';
import '../../core/network/json.dart';
import '../../core/network/json_keys.dart';

part 'production_models.freezed.dart';
part 'production_models.g.dart';

/// Partiyadagi bitta bosqich holati. Sonlar serverdan keladi —
/// ilova kutayotgan sonni o'zi hisoblamaydi.
///
/// `StageState`: backend faqat yoqilgan bosqichlarni qaytaradi;
/// bichuvda `waiting` — `null`.
@Freezed(toJson: false)
abstract class BatchStage with _$BatchStage {
  const factory BatchStage({
    @JsonKey(fromJson: jStage) required Stage stage,

    /// Modelda o'chirilgan bosqich "o'tkazib yuboriladi".
    @JsonKey(fromJson: jBoolTrue) required bool enabled,
    @JsonKey(fromJson: jInt) required int done,
    @JsonKey(fromJson: jInt) required int waiting,
    @JsonKey(name: 'brak', fromJson: jInt) required int defect,
  }) = _BatchStage;

  factory BatchStage.fromJson(Map<String, dynamic> json) =>
      _$BatchStageFromJson(json);
}

/// Partiyaga berilgan xomashyo loti.
@Freezed(fromJson: false, toJson: false)
abstract class BatchLot with _$BatchLot {
  const factory BatchLot({
    required int materialId,
    required String title,
    required double kg,
  }) = _BatchLot;

  factory BatchLot.fromJson(Map<String, dynamic> j) {
    final name = asString(j['name']);
    final color = asStringOrNull(j['color']);
    return BatchLot(
      materialId: asInt(j['raw_material_id']),
      title: color == null ? name : '$name, $color',
      kg: asDouble(j['kg']),
    );
  }
}

/// Tannarxdagi bitta bosqich haqi (`StageCostOut`).
@Freezed(toJson: false)
abstract class StageCost with _$StageCost {
  const factory StageCost({
    @JsonKey(fromJson: jStage) required Stage stage,
    @JsonKey(fromJson: jInt) required int qty,
    @JsonKey(name: 'amount_uzs', fromJson: jDouble) required double amount,

    /// 1 dona uchun o'rtacha haq.
    @JsonKey(name: 'unit_uzs', fromJson: jDouble) required double unit,
  }) = _StageCost;

  factory StageCost.fromJson(Map<String, dynamic> json) =>
      _$StageCostFromJson(json);
}

List<StageCost> _readStageCosts(Object? v) =>
    asList(v).map(StageCost.fromJson).toList();

/// Partiya tannarxi (`CostOut`). Faqat boshliqqa keladi.
///
/// 1 dona tannarxi = mato ulushi + bo'limlar haqi + qo'shimcha xarajat.
@Freezed(toJson: false)
abstract class BatchCost with _$BatchCost {
  const factory BatchCost({
    /// Partiyaga ketgan mato puli.
    @JsonKey(name: 'material_uzs', fromJson: jDouble) required double materialTotal,
    @JsonKey(name: 'cut_qty', fromJson: jInt) required int cutQty,
    @JsonKey(name: 'material_unit_uzs', fromJson: jDouble)
    required double materialUnit,
    @JsonKey(fromJson: _readStageCosts) required List<StageCost> stages,
    @JsonKey(name: 'wages_unit_uzs', fromJson: jDouble) required double wagesUnit,

    /// Matodan tayyor mahsulotgacha 1 dona.
    @JsonKey(name: 'production_unit_uzs', fromJson: jDouble)
    required double productionUnit,

    /// Boshliq qo'shgan xarajat (svet, suv...) 1 dona uchun.
    @JsonKey(name: 'overhead_unit_uzs', fromJson: jDouble)
    required double overheadUnit,
    @JsonKey(name: 'unit_cost_uzs', fromJson: jDouble) required double unitCost,
    @JsonKey(name: 'produced_qty', fromJson: jInt) required int producedQty,
    @JsonKey(name: 'sold_qty', fromJson: jInt) required int soldQty,
    @JsonKey(name: 'available_qty', fromJson: jInt) required int availableQty,
  }) = _BatchCost;

  factory BatchCost.fromJson(Map<String, dynamic> json) =>
      _$BatchCostFromJson(json);
}

/// `GET /stats/batch-costs` ro'yxatidagi qator: partiya + uning tannarxi.
///
/// Element sxemasi OpenAPI da yo'q va baza bo'sh bo'lgani uchun jonli
/// tekshirilmagan: tannarx `cost` ichida ham, tekis (`CostOut` kalitlari
/// qator ichida) ham kelsa o'qiladi.
@Freezed(fromJson: false, toJson: false)
abstract class BatchCostRow with _$BatchCostRow {
  const factory BatchCostRow({
    required int batchId,
    required String code,
    required String? modelName,
    required int? branchId,
    required BatchCost cost,
  }) = _BatchCostRow;

  factory BatchCostRow.fromJson(Map<String, dynamic> j) => BatchCostRow(
        batchId: asInt(j['batch_id'] ?? j['id']),
        code: asString(j['code'] ?? j['batch_code'], fallback: '—'),
        modelName: asStringOrNull(j['model_name']),
        branchId: asIntOrNull(j['filial_id']),
        cost: BatchCost.fromJson(j['cost'] is Map ? asMap(j['cost']) : j),
      );
}

enum BatchStatus {
  open('open'),
  closed('done');

  const BatchStatus(this.wire);
  final String wire;

  static BatchStatus fromWire(String v) =>
      v == 'done' ? BatchStatus.closed : BatchStatus.open;
}

/// Partiya.
///
/// `fromJson` qo'lda: bosqichlar 8 tagacha to'ldiriladi, ish va brak
/// yozuvlari bitta ro'yxatga birlashtiriladi.
@Freezed(fromJson: false, toJson: false)
abstract class Batch with _$Batch {
  const Batch._();

  const factory Batch({
    required int id,
    required String code,
    required int branchId,
    required int? modelId,
    required String? modelName,
    required String? modelImage,
    required int cutQty,
    required BatchStatus status,
    required DateTime createdAt,
    required String? note,
    required List<BatchLot> lots,

    /// 8 ta bosqich (o'chirilganlari `enabled: false`). Ro'yxatda kelmaydi —
    /// faqat partiya sahifasida (`hasDetails`).
    required List<BatchStage> stages,

    /// Bosqich yozuvlari va braklar (yangisi tepada).
    @Default(<StageRecord>[]) List<StageRecord> records,
    @Default(false) bool hasDetails,

    /// Tannarx — faqat boshliqqa va faqat partiya sahifasida.
    BatchCost? cost,
  }) = _Batch;

  factory Batch.fromJson(Map<String, dynamic> j) {
    final hasDetails = j['stages'] is List;
    final byStage = {
      for (final s in asList(j['stages']).map(BatchStage.fromJson)) s.stage: s,
    };
    final stages = hasDetails
        ? [
            for (final st in Stage.values)
              byStage[st] ??
                  BatchStage(
                    stage: st,
                    // Model tanlanmaguncha bosqichlar noma'lum — yoqilgan
                    // deb ko'rsatiladi.
                    enabled: j['model_id'] == null,
                    done: 0,
                    waiting: 0,
                    defect: 0,
                  ),
          ]
        : const <BatchStage>[];
    final records = [
      ...asList(j['works']).map(StageRecord.fromWork),
      ...asList(j['defects']).map(StageRecord.fromDefect),
    ]..sort((a, b) {
        final d = b.date.compareTo(a.date);
        return d != 0 ? d : b.id.compareTo(a.id);
      });
    return Batch(
      id: asInt(j['id']),
      code: asString(j['code']),
      branchId: asInt(j['filial_id']),
      modelId: asIntOrNull(j['model_id']),
      modelName: asStringOrNull(j['model_name']),
      modelImage: null,
      cutQty: asInt(j['cut_qty']),
      status: BatchStatus.fromWire(asString(j['status'])),
      createdAt: asDate(j['created_at']),
      note: asStringOrNull(j['note']),
      lots: asList(j['materials']).map(BatchLot.fromJson).toList(),
      stages: stages,
      records: records,
      hasDetails: hasDetails,
      cost: j['cost'] is Map ? BatchCost.fromJson(asMap(j['cost'])) : null,
    );
  }

  BatchStage stageOf(Stage s) => stages.firstWhere(
        (e) => e.stage == s,
        orElse: () =>
            BatchStage(stage: s, enabled: true, done: 0, waiting: 0, defect: 0),
      );
}

/// Bosqich yozuvi: bajarilgan ish yoki brak.
@Freezed(fromJson: false, toJson: false)
abstract class StageRecord with _$StageRecord {
  const factory StageRecord({
    required int id,
    required Stage stage,
    required bool isDefect,
    required int? workerId,
    required String? workerName,
    required int qty,
    required double rate,
    required double amount,
    required DateTime date,
    required String? note,
  }) = _StageRecord;

  /// `WorkOut` — bajarilgan ish.
  factory StageRecord.fromWork(Map<String, dynamic> j) => StageRecord(
        id: asInt(j['id']),
        stage: Stage.fromWire(asString(j['stage'])),
        isDefect: false,
        workerId: asIntOrNull(j['worker_id']),
        workerName: asStringOrNull(j['worker_name']),
        qty: asInt(j['qty']),
        rate: asDouble(j['rate_uzs']),
        amount: asDouble(j['amount_uzs']),
        date: asDate(j['date']),
        note: null,
      );

  /// `DefectOut` — brak.
  factory StageRecord.fromDefect(Map<String, dynamic> j) => StageRecord(
        id: asInt(j['id']),
        stage: Stage.fromWire(asString(j['stage'])),
        isDefect: true,
        workerId: null,
        workerName: null,
        qty: asInt(j['qty']),
        rate: 0,
        amount: 0,
        date: asDate(j['date']),
        note: asStringOrNull(j['note']),
      );
}

/// "Bajarildi" oynasidagi bitta qator.
@Freezed(fromJson: false, toJson: false)
abstract class WorkLine with _$WorkLine {
  const WorkLine._();

  const factory WorkLine({required int workerId, required int qty}) =
      _WorkLine;

  Map<String, Object?> toJson() => {'worker_id': workerId, 'qty': qty};
}

/// Yangi partiya uchun lot tanlovi.
@Freezed(fromJson: false, toJson: false)
abstract class LotInput with _$LotInput {
  const LotInput._();

  const factory LotInput({required int materialId, required double kg}) =
      _LotInput;

  Map<String, Object?> toJson() => {'raw_material_id': materialId, 'kg': kg};
}
