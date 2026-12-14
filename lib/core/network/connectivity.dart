import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';

/// Qurilma tarmoqqa ulanganmi (Wi‑Fi/mobil). Plagin bo'lmasa — `true`.
final deviceConnectivityProvider = StreamProvider<bool>((ref) async* {
  final connectivity = Connectivity();
  bool online(List<ConnectivityResult> r) =>
      r.any((e) => e != ConnectivityResult.none);
  try {
    yield online(await connectivity.checkConnectivity());
  } on Object {
    yield true;
  }
  yield* connectivity.onConnectivityChanged.map(online).handleError((_) {});
});

/// "Internet yo'q" chizig'i ko'rinsinmi: qurilma uzilgan yoki oxirgi
/// so'rov tarmoq xatosi bilan tugagan.
final isOfflineProvider = Provider<bool>((ref) {
  final device = ref.watch(deviceConnectivityProvider).when(
        data: (v) => v,
        loading: () => true,
        error: (_, _) => true,
      );
  final api = ref.watch(networkStatusProvider);
  return !device || !api;
});
