import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:miniboss_tikuv_sexi/core/auth/access.dart';
import 'package:miniboss_tikuv_sexi/core/auth/auth_controller.dart';
import 'package:miniboss_tikuv_sexi/core/auth/session.dart';
import 'package:miniboss_tikuv_sexi/core/domain/enums.dart';
import 'package:miniboss_tikuv_sexi/core/format/format.dart';
import 'package:miniboss_tikuv_sexi/core/network/json.dart';
import 'package:miniboss_tikuv_sexi/core/network/api_client.dart';
import 'package:miniboss_tikuv_sexi/core/network/api_failure.dart';
import 'package:miniboss_tikuv_sexi/features/admin/admin_models.dart';
import 'package:miniboss_tikuv_sexi/features/models/garment_models.dart';
import 'package:miniboss_tikuv_sexi/features/production/production_models.dart';
import 'package:miniboss_tikuv_sexi/features/models/model_form.dart';
import 'package:miniboss_tikuv_sexi/features/sales/sales_models.dart';
import 'package:miniboss_tikuv_sexi/features/stats/stats_models.dart';
import 'package:miniboss_tikuv_sexi/features/workers/worker_models.dart';
import 'package:miniboss_tikuv_sexi/routing/app_router.dart';
import 'package:miniboss_tikuv_sexi/routing/menu.dart';

const nb = ' ';

void main() {
  group('Fmt — TZ dagi raqam ko\'rinishi', () {
    test("so'm: 1 250 000 so'm", () {
      expect(Fmt.uzs(1250000), "1${nb}250${nb}000${nb}so'm");
    });
    test(r'dollar: $1 250,00', () {
      expect(Fmt.usd(1250), '\$1${nb}250,00');
    });
    test('kg: 12,5 kg', () {
      expect(Fmt.kg(12.5), '12,5${nb}kg');
      expect(Fmt.kg(120), '120${nb}kg');
    });
    test('sana: 14.12.2026', () {
      expect(Fmt.date(DateTime(2026, 12, 14)), '14.12.2026');
    });
    test("kiritilgan raqamni o'qish: bo'sh joy va vergul", () {
      expect(Fmt.parse('1 250 000'), 1250000);
      expect(Fmt.parse('12,5'), 12.5);
      expect(Fmt.parse('12.5'), 12.5);
      expect(Fmt.parse(''), isNull);
      expect(Fmt.parseInt('12,5'), isNull);
    });
    test("yozishda guruhlash, kursor o'rtadan sakramaydi", () {
      final f = GroupedNumberFormatter(decimals: 2);
      TextEditingValue edit(String old, String text, int cursor) => f.formatEditUpdate(
            TextEditingValue(text: old),
            TextEditingValue(text: text, selection: TextSelection.collapsed(offset: cursor)),
          );
      // Oxiriga yozish: guruhlanadi, kursor oxirida.
      final a = edit('125 000', '1250000', 7);
      expect(a.text, '1 250 000');
      expect(a.selection.end, 9);
      // "1 250 000" da 2 ni 3 ga almashtirish: kursor "3" dan keyin qoladi.
      final b = edit('1 250 000', '1 350 000', 3);
      expect(b.text, '1 350 000');
      expect(b.selection.end, 3);
      // Kasr: vergul va nuqta qabul qilinadi, 2 xonadan ortig'i yo'q.
      expect(edit('12', '12.5', 4).text, '12,5');
      expect(edit('12,55', '12,555', 6).text, '12,55');
    });
  });

  group('Model stavkasi', () {
    test('narx + qo\'shimcha xizmat: "2 000 + 300 = 2 300"', () {
      expect(
        rateBreakdown(price: 2000, extraService: 300),
        '2${nb}000 + 300 = 2${nb}300',
      );
    });
    test('bichuvda DTF ham qo\'shiladi', () {
      expect(
        rateBreakdown(price: 2000, extraService: 100, dtf: 300),
        '2${nb}000 + 300 + 100 = 2${nb}400',
      );
    });
  });

  group('Rollar va ruxsat', () {
    test('bosh manager 2- va 3-filialda faqat ko\'radi', () {
      for (final s in [Section.production, Section.workers, Section.models, Section.payroll]) {
        expect(accessFor(Role.headManager, s, 1), Access.edit);
        expect(accessFor(Role.headManager, s, 2), Access.view);
        expect(accessFor(Role.headManager, s, 3), Access.view);
      }
      expect(accessFor(Role.headManager, Section.materials, 1), Access.view);
    });
    test('omborchi modellarni faqat ko\'radi', () {
      expect(accessFor(Role.storekeeper, Section.models, 1), Access.view);
      expect(accessFor(Role.storekeeper, Section.materials, 1), Access.edit);
      expect(accessFor(Role.storekeeper, Section.production, 1), Access.none);
    });
    test('boshliq "Hammasi" da yozish uchun filial tanlaydi', () {
      expect(accessFor(Role.boss, Section.production, null), Access.pickBranch);
      expect(accessFor(Role.boss, Section.production, 2), Access.edit);
      expect(accessFor(Role.boss, Section.users, null), Access.edit);
    });
    test('har rol faqat o\'z menyusini ko\'radi', () {
      Set<Section> menu(Role r) => menuFor(r).map((e) => e.section).toSet();
      expect(menu(Role.seller), {Section.sales, Section.sellerStock, Section.customers});
      expect(menu(Role.boss), containsAll([Section.stats, Section.users, Section.activity]));
      expect(menu(Role.assistantManager).contains(Section.users), isFalse);
      expect(menu(Role.storekeeper).contains(Section.workers), isFalse);
    });
    test('menyuda yo\'q yo\'lga kirib bo\'lmaydi', () {
      SignedIn as(Role role) => SignedIn(
            me: Me(id: 1, fullName: 'Test', role: role, branchId: 1),
            branches: const [Branch(id: 1, name: '1-filial')],
          );
      expect(resolveRedirect(as(Role.seller), '/users'), '/sales');
      expect(resolveRedirect(as(Role.seller), '/customers/5'), isNull);
      expect(resolveRedirect(as(Role.boss), '/login'), '/stats');
      expect(resolveRedirect(const SignedOut(), '/production'), '/login');
    });
  });

  group('Backend javoblarini o\'qish', () {
    test("422 xato: details.fields ro'yxati maydon ostiga", () {
      final e = DioException(
        requestOptions: RequestOptions(path: '/batches'),
        type: DioExceptionType.badResponse,
        response: Response(
          requestOptions: RequestOptions(path: '/batches'),
          statusCode: 409,
          data: {
            'error': {
              'code': 'INSUFFICIENT_STOCK',
              'message': 'Qoldiq yetarli emas',
              'details': {
                'fields': [
                  {'field': 'materials.0.kg', 'message': 'Qoldiq: 12,5 kg'},
                ],
              },
            },
          },
        ),
      );
      final f = mapDioException(e);
      expect(f, isA<ValidationFailure>());
      expect((f as ValidationFailure).code, 'INSUFFICIENT_STOCK');
      expect(f.fieldErrors, {'materials.0.kg': 'Qoldiq: 12,5 kg'});
    });

    test('403 va 5xx — TZ dagi matnlar', () {
      DioException withStatus(int code) => DioException(
            requestOptions: RequestOptions(path: '/x'),
            type: DioExceptionType.badResponse,
            response: Response(requestOptions: RequestOptions(path: '/x'), statusCode: code),
          );
      expect(mapDioException(withStatus(403)), isA<ForbiddenFailure>());
      expect(mapDioException(withStatus(502)), isA<ServerFailure>());
      expect(mapDioException(withStatus(429)), isA<RateLimitedFailure>());
    });

    test('sahifa: {items, total} — keyingi sahifa bormi', () {
      final p = PageResult.fromJson(
        {'items': List.generate(20, (i) => {'id': i}), 'total': 45},
        (j) => asInt(j['id']),
        page: 2,
        limit: 20,
      );
      expect(p.hasMore, isTrue);
      final last = PageResult.fromJson(
        {'items': List.generate(5, (i) => {'id': i}), 'total': 45},
        (j) => asInt(j['id']),
        page: 3,
        limit: 20,
      );
      expect(last.hasMore, isFalse);
    });

    test("partiya: o'chirilgan bosqich, bichuvda waiting=null, yozuvlar", () {
      final b = Batch.fromJson({
        'id': 1,
        'code': 'P-001',
        'filial_id': 1,
        'model_id': 3,
        'model_name': 'Tuyaqushcha',
        'cut_qty': 100,
        'status': 'open',
        'materials': [
          {'raw_material_id': 7, 'name': 'Interlok', 'color': 'qora', 'kg': '12.500'},
        ],
        'stages': [
          {'stage': 'bichuv', 'name': 'Bichuv', 'done': 100, 'brak': 0, 'waiting': null},
          {'stage': 'overlok', 'name': 'Overlok', 'done': 40, 'brak': 2, 'waiting': 58},
          {'stage': 'upakovka', 'name': 'Upakovka', 'done': 0, 'brak': 0, 'waiting': 0},
        ],
        'works': [
          {'id': 5, 'stage': 'overlok', 'worker_id': 2, 'worker_name': 'Ali', 'qty': 40,
           'rate_uzs': 800, 'amount_uzs': 32000, 'date': '2026-12-14'},
        ],
        'defects': [
          {'id': 9, 'stage': 'overlok', 'qty': 2, 'note': 'chok', 'date': '2026-12-15'},
        ],
      });
      expect(b.stages, hasLength(8));
      expect(b.stageOf(Stage.bichuv).waiting, 0);
      expect(b.stageOf(Stage.overlok).waiting, 58);
      expect(b.stageOf(Stage.overlok).defect, 2);
      expect(b.stageOf(Stage.tikuv).enabled, isFalse);
      expect(b.lots.single.title, 'Interlok, qora');
      expect(b.lots.single.kg, 12.5);
      expect(b.records.first.isDefect, isTrue);
      expect(b.records.last.amount, 32000);
    });

    test("model: qo'shimcha xizmat har bosqichga yoziladi", () {
      const input = GarmentModelInput(
        name: 'Tuyaqushcha',
        color: null,
        parts: ['Shim', 'Kofta'],
        stages: [
          StagePrice(stage: Stage.bichuv, enabled: true, price: 2000),
          StagePrice(stage: Stage.piston, enabled: false, price: 0),
        ],
        dtfPrice: 300,
        extraService: 100,
      );
      final json = input.toJson();
      final stages = json['stages']! as List;
      expect((stages.first as Map)['extra_uzs'], 100);
      expect((stages.first as Map)['price_uzs'], 2000);
      expect(json['dtf_price_uzs'], 300);
      expect((json['parts']! as List).last, {'name': 'Kofta', 'sort': 1});
    });

    test('generatsiya qilingan fromJson: satr sonlar, yo\'q kalitlar', () {
      final w = Worker.fromJson({
        'id': '7',
        'filial_id': 2.0,
        'full_name': 'Ali',
        'phone': '',
        'position': 'tikuv',
      });
      expect(w.id, 7);
      expect(w.branchId, 2);
      expect(w.phone, isNull, reason: "bo'sh satr — null");
      expect(w.position, Position.tikuvchi);
      expect(w.hiredAt, isNull);
      expect(w.isActive, isTrue, reason: 'kalit kelmasa faol');

      final u = AppUser.fromJson({'id': 1, 'role': 'boss', 'is_active': false});
      expect(u.isBlocked, isTrue);
      expect(u.branchId, isNull);

      final s = Sale.fromJson({
        'id': 1,
        'status': 'cancelled',
        'items': [
          {'model_id': 3, 'qty': '4', 'currency': 'USD'},
        ],
      });
      expect(s.isCancelled, isTrue);
      expect(s.totalQty, 4);
      expect(s.items.single.currency, Currency.usd);

      final o = StatsOverview.fromJson({
        'totals': {'produced_qty': 10, 'revenue_uzs': '1500.5'},
      });
      expect(o.producedQty, 10);
      expect(o.soldUzs, 1500.5);
      expect(o.netProfitUzs, 0);
    });

    test('tannarx: partiyada cost (CostOut), boshqalarga null', () {
      const cost = {
        'material_uzs': 1000000,
        'cut_qty': 100,
        'material_unit_uzs': 10000,
        'stages': [
          {'stage': 'tikuv', 'name': 'Tikuv', 'qty': 100, 'amount_uzs': 200000, 'unit_uzs': 2000},
        ],
        'wages_unit_uzs': 2000,
        'production_unit_uzs': 12000,
        'overhead_unit_uzs': 500,
        'unit_cost_uzs': 12500,
        'produced_qty': 90,
        'sold_qty': 40,
        'available_qty': 50,
      };
      final b = Batch.fromJson({'id': 1, 'stages': <Object>[], 'cost': cost});
      expect(b.cost!.unitCost, 12500);
      expect(b.cost!.stages.single.stage, Stage.tikuv);
      expect(b.cost!.availableQty, 50);
      expect(Batch.fromJson({'id': 1, 'cost': null}).cost, isNull);

      // batch-costs qatori: tannarx ichkarida ham, tekis ham bo'lishi mumkin.
      final nested = BatchCostRow.fromJson({'batch_id': 7, 'code': 'P-7', 'cost': cost});
      final flat = BatchCostRow.fromJson({'id': 7, 'code': 'P-7', ...cost});
      expect(nested.batchId, 7);
      expect(flat.batchId, 7);
      expect(flat.cost, nested.cost);
    });

    test('sof foyda: jami va qatorlar, foyda kelmasa tushum − tannarx', () {
      final p = StatsProfit.fromJson({
        'totals': {
          'qty': 5,
          'revenue_uzs': 100000,
          'cost_uzs': 60000,
          'profit_uzs': 40000,
          'margin_percent': 40,
        },
        'by_model': [
          {'model_name': 'Tuyaqushcha', 'qty': 5, 'revenue_uzs': 100000, 'cost_uzs': 60000},
        ],
        'by_filial': [
          {'filial_id': 2, 'profit_uzs': 1000},
        ],
        'by_day': [
          {'date': '2026-12-15', 'profit_uzs': 2},
          {'date': '2026-12-14', 'profit_uzs': 1},
        ],
      });
      expect(p.marginPercent, 40);
      expect(p.byModel.single.profit, 40000);
      expect(p.byBranch.single.name, '2-filial');
      expect([for (final d in p.byDay) d.name], ['2026-12-14', '2026-12-15']);
    });

    test('freezed: qiymat bo\'yicha tenglik va copyWith', () {
      const a = StagePrice(stage: Stage.tikuv, enabled: true, price: 500);
      expect(a, const StagePrice(stage: Stage.tikuv, enabled: true, price: 500));
      expect(a.copyWith(extra: 50).extra, 50);
      expect(a.extra, 0);
    });
  });
}
