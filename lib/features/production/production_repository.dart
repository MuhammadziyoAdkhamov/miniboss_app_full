import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/enums.dart';
import '../../core/network/api_client.dart';
import '../../core/network/json.dart';
import '../../core/network/providers.dart';
import 'production_models.dart';

/// Managerning bosh ko'rsatkichlari.
class ProductionSummary {
  const ProductionSummary({
    required this.openBatches,
    required this.waitingQty,
    required this.todayDoneQty,
  });

  final int openBatches;
  final int waitingQty;
  final int todayDoneQty;
}

/// "Bajarildi" natijasi.
class WorkResult {
  const WorkResult({required this.batch});

  final Batch batch;
}

class ProductionRepository {
  ProductionRepository(this._api);

  final ApiClient _api;

  /// Bosh sahifa hisobida bir vaqtda so'raladigan partiya tafsilotlari.
  static const detailConcurrency = 8;

  /// Ochiq partiyalar soni, bosqichlarda kutayotgan dona (ochiq
  /// partiyalar tafsilotidan) va bugun bajarilgan ish.
  Future<ProductionSummary> summary({int? branchId}) async {
    final today = dateOnly(DateTime.now());
    final open = await _api.getAll(
      '/batches',
      query: {'filial_id': branchId, 'status': BatchStatus.open.wire},
    );
    // Ro'yxatda bosqichlar yo'q — tafsilotni 8 tadan so'raymiz, serverni
    // bir vaqtda yuzlab so'rov bilan bosmaslik uchun.
    final details = <Batch>[];
    for (var i = 0; i < open.length; i += detailConcurrency) {
      final chunk = open.skip(i).take(detailConcurrency);
      details.addAll(
        await Future.wait([for (final b in chunk) batch(asInt(b['id']))]),
      );
    }
    final waiting = details.fold<int>(
      0,
      (sum, b) => sum + b.stages.fold<int>(0, (s, st) => s + st.waiting),
    );
    final works = await _api.getAll(
      '/stage-works',
      query: {'filial_id': branchId, 'from': today, 'to': today},
    );
    return ProductionSummary(
      openBatches: open.length,
      waitingQty: waiting,
      todayDoneQty: works.fold<int>(0, (s, w) => s + asInt(w['qty'])),
    );
  }

  Future<PageResult<Batch>> batches({
    required int page,
    int? branchId,
    BatchStatus? status,
  }) {
    return _api.getPage(
      '/batches',
      page: page,
      fromJson: Batch.fromJson,
      query: {'filial_id': branchId, 'status': status?.wire},
    );
  }

  /// Partiya, 8 bosqich holati, yozuvlar va braklar.
  Future<Batch> batch(int id) async =>
      Batch.fromJson(await _api.get('/batches/$id'));

  Future<Batch> create({
    required int branchId,
    required List<LotInput> lots,
    required String? note,
    required String key,
  }) async {
    final json = await _api.post(
      '/batches',
      idempotencyKey: key,
      data: {
        'filial_id': branchId,
        'materials': [for (final l in lots) l.toJson()],
        'note': note,
      },
    );
    return Batch.fromJson(json);
  }

  Future<void> updateNote(int id, String? note, {required String key}) =>
      _api.patch('/batches/$id', data: {'note': note}, idempotencyKey: key);

  /// 1 dona uchun qo'shimcha xarajat (svet, suv, ijara...). Faqat boshliq.
  /// Server shu partiyadan qilingan sotuvlar foydasini qayta hisoblaydi.
  Future<Batch> setOverhead(int id, int overheadUzs, {required String key}) async =>
      Batch.fromJson(
        await _api.put(
          '/batches/$id/overhead',
          data: {'overhead_uzs': overheadUzs},
          idempotencyKey: key,
        ),
      );

  /// Faqat bichuv yozuvi bo'lmasa; xomashyo qoldiqqa qaytadi.
  Future<void> delete(int id) => _api.delete('/batches/$id');

  /// Bosqich yozuvi. Bichuvdagi birinchi yozuvda [modelId] majburiy.
  Future<WorkResult> addWork({
    required int batchId,
    required Stage stage,
    required DateTime date,
    required List<WorkLine> lines,
    int? modelId,
    required String key,
  }) async {
    final json = await _api.post(
      '/batches/$batchId/stage-works',
      idempotencyKey: key,
      data: {
        'stage': stage.wire,
        'date': dateOnly(date),
        'model_id': ?modelId,
        'entries': [for (final l in lines) l.toJson()],
      },
    );
    return WorkResult(batch: Batch.fromJson(asMap(json['batch'])));
  }

  /// Brak: izoh majburiy, bichuvda yozilmaydi.
  Future<void> addDefect({
    required int batchId,
    required Stage stage,
    required int qty,
    required DateTime date,
    required String note,
    required String key,
  }) =>
      _api.post(
        '/batches/$batchId/defects',
        idempotencyKey: key,
        data: {
          'stage': stage.wire,
          'qty': qty,
          'date': dateOnly(date),
          'note': note,
        },
      );

  Future<void> updateWork(
    int workId, {
    required int qty,
    required DateTime date,
    int? workerId,
    required String key,
  }) =>
      _api.patch(
        '/stage-works/$workId',
        idempotencyKey: key,
        data: {'qty': qty, 'date': dateOnly(date), 'worker_id': ?workerId},
      );

  Future<void> deleteRecord(StageRecord record) => record.isDefect
      ? _api.delete('/defects/${record.id}')
      : _api.delete('/stage-works/${record.id}');
}

final productionRepositoryProvider = Provider<ProductionRepository>(
  (ref) => ProductionRepository(ref.watch(apiClientProvider)),
);
