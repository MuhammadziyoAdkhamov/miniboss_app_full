import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/garment_models.dart';
import '../models/models_repository.dart';
import 'production_models.dart';
import 'production_repository.dart';

/// Managerning bosh ko'rsatkichlari (filial bo'yicha).
final productionSummaryProvider =
    FutureProvider.autoDispose.family<ProductionSummary, int?>(
  (ref, branchId) =>
      ref.watch(productionRepositoryProvider).summary(branchId: branchId),
);

/// Partiya sahifasi (bosqichlar, yozuvlar, braklar).
final batchProvider = FutureProvider.autoDispose.family<Batch, int>(
  (ref, id) => ref.watch(productionRepositoryProvider).batch(id),
);

/// Partiya modeli (stavkalarni ko'rsatish uchun).
final modelByIdProvider = FutureProvider.autoDispose.family<GarmentModel, int>(
  (ref, id) => ref.watch(modelsRepositoryProvider).byId(id),
);

/// Faol modellar (bichuvda tanlash).
final activeModelsProvider = FutureProvider.autoDispose<List<GarmentModel>>(
  (ref) => ref.watch(modelsRepositoryProvider).active(),
);
