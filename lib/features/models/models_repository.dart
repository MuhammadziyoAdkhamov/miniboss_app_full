import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/network/api_client.dart';
import '../../core/network/json.dart';
import '../../core/network/providers.dart';
import 'garment_models.dart';

class ModelsRepository {
  ModelsRepository(this._api);

  final ApiClient _api;

  Future<PageResult<GarmentModel>> list({
    required int page,
    String? query,
    bool onlyActive = false,
    int limit = ApiClient.pageSize,
  }) {
    return _api.getPage(
      '/models',
      page: page,
      limit: limit,
      fromJson: GarmentModel.fromJson,
      query: {'q': query, 'is_active': onlyActive ? true : null},
    );
  }

  /// Faol modellar (bichuvda tanlash uchun).
  Future<List<GarmentModel>> active() async =>
      (await list(page: 1, onlyActive: true, limit: 200)).items;

  Future<GarmentModel> byId(int id) async =>
      GarmentModel.fromJson(await _api.get('/models/$id'));

  Future<GarmentModel> create(GarmentModelInput input, {required String key}) async =>
      GarmentModel.fromJson(
        await _api.post('/models', data: input.toJson(), idempotencyKey: key),
      );

  Future<GarmentModel> update(int id, GarmentModelInput input, {required String key}) async =>
      GarmentModel.fromJson(
        await _api.patch('/models/$id', data: input.toJson(), idempotencyKey: key),
      );

  /// O'chirish. Ishlatilgan model o'chmaydi, nofaol qilinadi — `true`
  /// qaytadi (`deactivated: true`).
  Future<bool> delete(int id) async {
    final json = await _api.delete('/models/$id');
    return asBool(json['deactivated']);
  }

  Future<void> setActive(int id, {required bool active}) =>
      _api.patch('/models/$id', data: {'is_active': active});

  /// Rasmni yuklaydi (jpg/png/webp, 5 MB gacha). Rasm oldindan 1600 px
  /// gacha kichraytirilgan (forma tekshiradi).
  Future<void> uploadPhoto(
    int modelId,
    Uint8List bytes, {
    required String fileName,
    String mimeType = 'image/jpeg',
  }) async {
    final data = FormData.fromMap({
      'file': MultipartFile.fromBytes(
        bytes,
        filename: fileName,
        contentType: DioMediaType.parse(mimeType),
      ),
    });
    await _api.post('/models/$modelId/photo', data: data);
  }
}

final modelsRepositoryProvider = Provider<ModelsRepository>(
  (ref) => ModelsRepository(ref.watch(apiClientProvider)),
);
