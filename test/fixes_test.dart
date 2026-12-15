import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:miniboss_tikuv_sexi/core/auth/auth_controller.dart';
import 'package:miniboss_tikuv_sexi/core/auth/session.dart';
import 'package:miniboss_tikuv_sexi/core/auth/token_storage.dart';
import 'package:miniboss_tikuv_sexi/core/domain/enums.dart';
import 'package:miniboss_tikuv_sexi/core/network/api_client.dart';
import 'package:miniboss_tikuv_sexi/core/network/api_failure.dart';
import 'package:miniboss_tikuv_sexi/core/network/auth_interceptor.dart';
import 'package:miniboss_tikuv_sexi/core/ui/theme.dart';
import 'package:miniboss_tikuv_sexi/core/ui/widgets/form_panel.dart';
import 'package:miniboss_tikuv_sexi/features/production/production_models.dart';
import 'package:miniboss_tikuv_sexi/features/production/widgets/stage_strip.dart';
import 'package:miniboss_tikuv_sexi/l10n/app_localizations.dart';
import 'package:miniboss_tikuv_sexi/routing/app_router.dart';

/// Javoblarni qo'lda beradigan adapter: har so'rov yoziladi.
class _ScriptedAdapter implements HttpClientAdapter {
  _ScriptedAdapter(this.handler);

  final (int, Object?) Function(RequestOptions o) handler;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final (status, body) = handler(options);
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('getAll — 500 dan ko\'p yozuv', () {
    test('total ga yetguncha sahifalab oladi', () async {
      final adapter = _ScriptedAdapter((o) {
        final page = int.parse('${o.queryParameters['page']}');
        final count = page < 3 ? 500 : 120;
        return (200, {
          'items': [for (var i = 0; i < count; i++) {'id': (page - 1) * 500 + i}],
          'total': 1120,
        });
      });
      final dio = Dio(BaseOptions(baseUrl: 'http://x'))..httpClientAdapter = adapter;
      final items = await ApiClient(dio).getAll('/batches');
      expect(items, hasLength(1120));
      expect(adapter.requests, hasLength(3));
    });
  });

  group('401 va token yangilash', () {
    test('kech kelgan 401 (eski token) — refresh qayta chaqirilmaydi', () async {
      final storage = MemoryTokenStorage();
      await storage.write(const AuthTokens(access: 'old', refresh: 'r'));
      var refreshCalls = 0;
      final adapter = _ScriptedAdapter((o) {
        if (o.path.endsWith('/auth/refresh')) {
          refreshCalls++;
          return (200, {'access': 'newer', 'refresh': 'r2'});
        }
        if (o.headers['Authorization'] == 'Bearer old') {
          // Javob kelguncha boshqa so'rov tokenni yangilab qo'ygan.
          storage.write(const AuthTokens(access: 'new', refresh: 'r1'));
          return (401, {'error': <String, Object?>{}});
        }
        return (200, {'ok': true});
      });
      final dio = Dio(BaseOptions(baseUrl: 'http://x'))..httpClientAdapter = adapter;
      dio.interceptors.add(
        AuthInterceptor(storage: storage, dio: dio, onSessionExpired: () {}),
      );
      final response = await dio.get<Object?>('/me');
      expect(refreshCalls, 0);
      expect(response.data, {'ok': true});
      expect(adapter.requests.last.headers['Authorization'], 'Bearer new');
    });
  });

  group('Idempotency-Key', () {
    testWidgets("ma'lumot o'zgarsa tarmoq xatosidan keyin yangi kalit", (tester) async {
      final keys = <String>[];
      var fail = true;
      late _ProbeState state;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          scaffoldMessengerKey: GlobalKey<ScaffoldMessengerState>(),
          home: Scaffold(body: _Probe(onState: (s) => state = s)),
        ),
      );
      Future<void> action(String key) async {
        keys.add(key);
        if (fail) {
          throw const NetworkFailure();
        }
      }

      // 1) Tarmoq xatosi — kalit saqlanadi.
      await state.submitWith(action);
      await state.submitWith(action);
      expect(keys[0], keys[1]);
      // 2) Maydon o'zgardi — keyingi urinish yangi kalit bilan.
      state.resetIdempotencyKey();
      fail = false;
      await state.submitWith(action);
      expect(keys[2], isNot(keys[1]));
      await tester.pumpAndSettle();
    });
  });

  group('Yo\'nalishlar', () {
    test('sotuvni faqat sotuvchi ochadi', () {
      SignedIn as(Role r) => SignedIn(me: _me(r), branches: const []);
      expect(resolveRedirect(as(Role.boss), '/sales/new'), '/sales');
      expect(resolveRedirect(as(Role.seller), '/sales/new'), isNull);
    });
  });

  group('Bosqich chizig\'i', () {
    testWidgets("to'liq nom va dona — 'Tikuv: 200', matn 16 px dan katta", (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: BatchProgress(
              cutQty: 600,
              stages: [
                for (final s in Stage.values)
                  BatchStage(
                    stage: s,
                    enabled: true,
                    done: s.index < 2 ? 600 : 0,
                    waiting: s == Stage.tikuv ? 200 : 0,
                    defect: 0,
                  ),
              ],
            ),
          ),
        ),
      );
      expect(find.textContaining('Tikuv'), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp('Tikuv: 200')), findsOneWidget);
      // Matn kamida 16 px.
      for (final t in tester.widgetList<RichText>(find.byType(RichText))) {
        expect(t.text.style?.fontSize ?? 16, greaterThanOrEqualTo(16));
      }
    });
  });
}

Me _me(Role r) => Me(id: 1, fullName: 'Test', role: r, branchId: 1);

class _Probe extends StatefulWidget {
  const _Probe({required this.onState});

  final void Function(_ProbeState) onState;

  @override
  State<_Probe> createState() => _ProbeState();
}

class _ProbeState extends State<_Probe> with FormSubmitMixin {
  @override
  void initState() {
    super.initState();
    widget.onState(this);
  }

  Future<void> submitWith(Future<void> Function(String) action) =>
      submit(action, popOnSuccess: false);

  @override
  Widget build(BuildContext context) => const SizedBox();
}
