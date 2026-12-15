import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// Ekran rasmlari uchun demo backend: haqiqiy API shaklida (OpenAPI
/// sxemalari bo'yicha) to'liq namunaviy ma'lumot. Tarmoqqa chiqmaydi.
class DemoBackend implements HttpClientAdapter {
  // Haqiqiy serverdagi parol bilan bir xil bo'lmasin (repo ochiq).
  static const password = 'soxta-parol-1';

  static const users = {
    '110000000': {'id': 1, 'full_name': 'Rustam Aliyev', 'role': 'boss', 'filial_id': null},
    '110000001': {'id': 2, 'full_name': 'Dilshod Karimov', 'role': 'head_manager', 'filial_id': 1},
    '110000002': {'id': 3, 'full_name': 'Nodira Yusupova', 'role': 'assistant_manager', 'filial_id': 2},
    '110000003': {'id': 4, 'full_name': 'Jasur Toshmatov', 'role': 'storekeeper', 'filial_id': 1},
    '110000004': {'id': 5, 'full_name': 'Malika Rahimova', 'role': 'seller', 'filial_id': null},
  };

  final _tokens = <String, Map<String, Object?>>{};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path.replaceFirst('/api/v1', '');
    final (status, body) = _handle(options.method, path, options);
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  static Map<String, Object?> _page(List<Object?> items, RequestOptions o) {
    final page = int.tryParse('${o.uri.queryParameters['page'] ?? 1}') ?? 1;
    return {'items': page > 1 ? <Object?>[] : items, 'total': items.length};
  }

  (int, Object?) _handle(String method, String path, RequestOptions o) {
    if (method == 'POST' && path == '/auth/login') {
      final data = o.data is Map ? o.data as Map : const {};
      final digits = '${data['phone']}'.replaceAll(RegExp(r'\D'), '');
      final key = digits.length >= 9 ? digits.substring(digits.length - 9) : digits;
      final user = users[key];
      if (user == null || data['password'] != password) {
        return (401, _error('UNAUTHORIZED', "Telefon raqami yoki parol noto'g'ri"));
      }
      final token = 'token-$key';
      _tokens[token] = user;
      return (200, {'access': token, 'refresh': 'r-$key', 'expires_in': 900, 'user': user});
    }
    final auth = '${o.headers['Authorization']}';
    final user = _tokens[auth.replaceFirst('Bearer ', '')];
    if (user == null) return (401, _error('UNAUTHORIZED', 'Avtorizatsiya kerak'));
    final isBoss = user['role'] == 'boss';

    if (path == '/me') return (200, {...user, 'phone': '+998 11 000 00 00', 'is_active': true});
    if (path == '/filials') {
      return (200, [
        {'id': 1, 'name': '1-filial', 'is_main': true},
        {'id': 2, 'name': '2-filial', 'is_main': false},
        {'id': 3, 'name': '3-filial', 'is_main': false},
      ]);
    }
    if (path == '/batches') {
      final status = o.uri.queryParameters['status'];
      final list = [for (final b in _batches) if (status == null || b['status'] == status) _batchOut(b)];
      return (200, _page(list, o));
    }
    final batchMatch = RegExp(r'^/batches/(\d+)$').firstMatch(path);
    if (batchMatch != null) {
      final id = int.parse(batchMatch.group(1)!);
      final b = _batches.firstWhere((e) => e['id'] == id, orElse: () => _batches.first);
      return (200, _batchDetail(b, withCost: isBoss));
    }
    if (path == '/stage-works') {
      return (200, _page([
        for (var i = 0; i < 6; i++) {'id': i + 1, 'qty': 40 + i * 12},
      ], o));
    }
    if (path == '/models') return (200, _page(_models, o));
    final modelMatch = RegExp(r'^/models/(\d+)$').firstMatch(path);
    if (modelMatch != null) {
      final id = int.parse(modelMatch.group(1)!);
      return (200, _models.firstWhere((m) => m['id'] == id, orElse: () => _models.first));
    }
    if (path == '/workers') return (200, _page(_workers, o));
    if (path == '/payroll') {
      return (200, {'month': '2026-12', 'filial_id': null, 'rows': _payrollRows, 'totals': <String, Object?>{}});
    }
    final payMatch = RegExp(r'^/payroll/(\d+)$').firstMatch(path);
    if (payMatch != null) {
      final id = int.parse(payMatch.group(1)!);
      final row = _payrollRows.firstWhere((r) => r['worker_id'] == id, orElse: () => _payrollRows.first);
      return (200, {
        'month': '2026-12',
        'summary': row,
        'works': [
          for (var i = 0; i < 5; i++)
            {
              'id': i + 1,
              'date': '2026-12-${(14 - i * 2).toString().padLeft(2, '0')}',
              'batch_id': 3 - i % 3,
              'batch_code': 'P-0${41 - i % 3}',
              'model_id': 1,
              'model_name': ['Tuyaqushcha', 'Futbolka oversize', 'Pijama to\'plam'][i % 3],
              'stage': row['position'],
              'stage_name': 'Tikuv',
              'qty': 60 + i * 15,
              'rate_uzs': 2300,
              'amount_uzs': (60 + i * 15) * 2300,
            },
        ],
        'advances': [
          {'id': 1, 'worker_id': id, 'amount_uzs': 500000, 'date': '2026-12-05', 'note': 'Bayramga', 'created_at': '2026-12-05T10:00:00+05:00'},
        ],
        'payments': [
          {'id': 2, 'worker_id': id, 'period': '2026-11', 'amount_uzs': 3200000, 'date': '2026-12-01', 'note': null, 'created_at': '2026-12-01T10:00:00+05:00'},
        ],
      });
    }
    if (path == '/raw-materials') return (200, _page(_raw, o));
    if (path == '/expenses') return (200, _page(_expenses, o));
    if (path == '/currency-rates') {
      return (200, {'date': '2026-12-15', 'usd_uzs': '12198.58', 'rate_date': '2026-12-15', 'is_fallback': false});
    }
    if (path == '/stock') {
      return (200, [
        {'filial_id': 1, 'model_id': 1, 'model_name': 'Tuyaqushcha', 'qty': 420},
        {'filial_id': 1, 'model_id': 2, 'model_name': 'Futbolka oversize', 'qty': 1180},
        {'filial_id': 2, 'model_id': 3, 'model_name': "Pijama to'plam", 'qty': 260},
        {'filial_id': 3, 'model_id': 4, 'model_name': 'Sport kostyum', 'qty': 95},
      ]);
    }
    if (path == '/stock/moves') {
      return (200, _page([
        {'id': 1, 'filial_id': 1, 'model_id': 2, 'model_name': 'Futbolka oversize', 'qty_delta': 300, 'reason': 'production', 'ref_id': 41, 'date': '2026-12-14', 'created_at': '2026-12-14T18:00:00+05:00'},
        {'id': 2, 'filial_id': 1, 'model_id': 2, 'model_name': 'Futbolka oversize', 'qty_delta': -120, 'reason': 'sale', 'ref_id': 18, 'date': '2026-12-13', 'created_at': '2026-12-13T12:00:00+05:00'},
        {'id': 3, 'filial_id': 1, 'model_id': 2, 'model_name': 'Futbolka oversize', 'qty_delta': 20, 'reason': 'sale_cancel', 'ref_id': 15, 'date': '2026-12-12', 'created_at': '2026-12-12T12:00:00+05:00'},
      ], o));
    }
    if (path == '/seller/stock') {
      return (200, [
        {'model_id': 1, 'model_name': 'Tuyaqushcha', 'thumb_url': null, 'qty': 420, 'by_filial': <Object?>[], 'price': '85000', 'currency': 'UZS'},
        {'model_id': 2, 'model_name': 'Futbolka oversize', 'thumb_url': null, 'qty': 1180, 'by_filial': <Object?>[], 'price': '6.50', 'currency': 'USD'},
        {'model_id': 3, 'model_name': "Pijama to'plam", 'thumb_url': null, 'qty': 260, 'by_filial': <Object?>[], 'price': null, 'currency': null},
        {'model_id': 4, 'model_name': 'Sport kostyum', 'thumb_url': null, 'qty': 95, 'by_filial': <Object?>[], 'price': '145000', 'currency': 'UZS'},
      ]);
    }
    if (path == '/clients') return (200, _page(_clients, o));
    if (path == '/sales') return (200, _page(_sales, o));
    if (path == '/users') {
      return (200, _page([
        for (final u in users.entries)
          {...u.value, 'phone': '+998 ${u.key.substring(0, 2)} ${u.key.substring(2, 5)} ${u.key.substring(5, 7)} ${u.key.substring(7)}', 'filial_name': null, 'is_active': u.value['id'] != 5},
      ], o));
    }
    if (path == '/activity') return (200, _page(_activity, o));
    if (path.startsWith('/stats/')) return (200, _stats(path.substring(7)));
    return (200, {'items': <Object?>[], 'total': 0});
  }

  // ─── Ma'lumot ────────────────────────────────────────────────────────

  static const _stageCodes = ['bichuv', 'overlok', 'tikuv', 'raspa', 'chistka', 'piston', 'dazmol', 'upakovka'];
  static const _stageNames = ['Bichuv', 'Overlok', 'Tikuv', 'Raspa', 'Chistka', 'Piston', 'Dazmol', 'Upakovka'];

  static final _models = [
    _model(1, 'Tuyaqushcha', "ko'k", 1500, ['Old', 'Orqa', 'Yeng', 'Kapyushon']),
    _model(2, 'Futbolka oversize', 'oq', 0, ['Old', 'Orqa', 'Yeng']),
    _model(3, "Pijama to'plam", 'pushti', 800, ['Kofta', 'Shim']),
    _model(4, 'Sport kostyum', 'qora', 2000, ['Kurtka', 'Shim', 'Yoqa']),
    _model(5, 'Bolalar kombinezoni', 'sariq', 0, ['Old', 'Orqa'], active: false),
  ];

  static Map<String, Object?> _model(int id, String name, String color, int dtf, List<String> parts, {bool active = true}) => {
        'id': id,
        'name': name,
        'color': color,
        'photo_url': null,
        'thumb_url': null,
        'dtf_price_uzs': dtf,
        'is_active': active,
        'parts': [for (var i = 0; i < parts.length; i++) {'id': i + 1, 'name': parts[i], 'sort': i}],
        'stages': [
          for (var i = 0; i < 8; i++)
            {
              'stage': _stageCodes[i],
              'enabled': !(id == 2 && i == 5),
              'price_uzs': [900, 600, 2000, 400, 300, 500, 450, 350][i],
              'extra_uzs': 300,
              'rate_uzs': [900, 600, 2000, 400, 300, 500, 450, 350][i] + 300,
            },
        ],
        'created_at': '2026-11-01T10:00:00+05:00',
      };

  static final _batches = [
    {'id': 3, 'code': 'P-041', 'filial_id': 1, 'model_id': 1, 'model_name': 'Tuyaqushcha', 'cut_qty': 600, 'status': 'open', 'note': 'Buyurtma: Chorsu, 25-dekabrgacha', 'created_at': '2026-12-12T09:00:00+05:00', 'progress': [600, 600, 480, 360, 300, 240, 120, 0]},
    {'id': 2, 'code': 'P-040', 'filial_id': 1, 'model_id': 2, 'model_name': 'Futbolka oversize', 'cut_qty': 1200, 'status': 'open', 'note': null, 'created_at': '2026-12-09T09:00:00+05:00', 'progress': [1200, 1200, 1200, 1100, 1000, 0, 900, 820]},
    {'id': 4, 'code': 'P-042', 'filial_id': 2, 'model_id': null, 'model_name': null, 'cut_qty': 0, 'status': 'open', 'note': null, 'created_at': '2026-12-15T08:00:00+05:00', 'progress': [0, 0, 0, 0, 0, 0, 0, 0]},
    {'id': 1, 'code': 'P-039', 'filial_id': 1, 'model_id': 3, 'model_name': "Pijama to'plam", 'cut_qty': 400, 'status': 'done', 'note': null, 'created_at': '2026-12-01T09:00:00+05:00', 'progress': [400, 400, 398, 398, 396, 396, 396, 396]},
  ];

  static Map<String, Object?> _batchOut(Map<String, Object?> b) => {
        for (final e in b.entries) if (e.key != 'progress') e.key: e.value,
        'total_kg': b['model_id'] == null ? '35.000' : '182.500',
        'materials': [
          {'raw_material_id': 7, 'name': 'Interlok', 'color': 'qora', 'kg': '120.000'},
          {'raw_material_id': 8, 'name': 'Futer 3 nitka', 'color': "ko'k", 'kg': '62.500'},
        ],
        'created_by': 2,
      };

  static Map<String, Object?> _batchDetail(Map<String, Object?> b, {required bool withCost}) {
    final p = (b['progress']! as List).cast<int>();
    final model = b['model_id'] == null ? null : _models.firstWhere((m) => m['id'] == b['model_id']);
    final enabled = [
      for (var i = 0; i < 8; i++)
        model == null || ((model['stages']! as List)[i] as Map)['enabled'] == true,
    ];
    final stages = <Map<String, Object?>>[];
    var prevDone = p[0];
    for (var i = 0; i < 8; i++) {
      if (!enabled[i]) continue;
      final done = p[i];
      final brak = i == 3 && done > 0 ? 4 : 0;
      stages.add({
        'stage': _stageCodes[i],
        'name': _stageNames[i],
        'done': done,
        'brak': brak,
        'waiting': i == 0 ? null : (prevDone - done - brak).clamp(0, 99999),
      });
      prevDone = done;
    }
    return {
      ..._batchOut(b),
      'stages': stages,
      'works': [
        if (p[0] > 0) {'id': 11, 'batch_id': b['id'], 'stage': 'bichuv', 'worker_id': 1, 'worker_name': 'Sherzod Bichuvchi', 'qty': p[0], 'rate_uzs': 1200, 'amount_uzs': p[0] * 1200, 'date': '2026-12-12', 'created_at': '2026-12-12T10:00:00+05:00'},
        if (p[2] > 0) {'id': 12, 'batch_id': b['id'], 'stage': 'tikuv', 'worker_id': 3, 'worker_name': 'Gulnora Tikuvchi', 'qty': 240, 'rate_uzs': 2300, 'amount_uzs': 552000, 'date': '2026-12-13', 'created_at': '2026-12-13T10:00:00+05:00'},
        if (p[2] > 0) {'id': 13, 'batch_id': b['id'], 'stage': 'tikuv', 'worker_id': 9, 'worker_name': 'Zarina Tikuvchi', 'qty': 240, 'rate_uzs': 2300, 'amount_uzs': 552000, 'date': '2026-12-14', 'created_at': '2026-12-14T10:00:00+05:00'},
      ],
      'defects': [
        if (p[3] > 0) {'id': 21, 'batch_id': b['id'], 'stage': 'raspa', 'qty': 4, 'note': 'Mato yirtilgan', 'date': '2026-12-14', 'created_at': '2026-12-14T11:00:00+05:00'},
      ],
      'cost': !withCost || b['model_id'] == null
          ? null
          : {
              'material_uzs': 18500000,
              'cut_qty': b['cut_qty'],
              'material_unit_uzs': 30833,
              'stages': [
                {'stage': 'bichuv', 'name': 'Bichuv', 'qty': 600, 'amount_uzs': 720000, 'unit_uzs': 1200},
                {'stage': 'tikuv', 'name': 'Tikuv', 'qty': 480, 'amount_uzs': 1104000, 'unit_uzs': 2300},
              ],
              'wages_unit_uzs': 7400,
              'production_unit_uzs': 38233,
              'overhead_unit_uzs': 1500,
              'unit_cost_uzs': 39733,
              'produced_qty': p[7],
              'sold_qty': 0,
              'available_qty': p[7],
            },
    };
  }

  static final _workers = [
    for (final (i, w) in [
      ('Sherzod Bichuvchi', 'bichuv'),
      ('Kamola Overlokchi', 'overlok'),
      ('Gulnora Tikuvchi', 'tikuv'),
      ('Lola Raspachi', 'raspa'),
      ('Feruza Chistkachi', 'chistka'),
      ('Aziz Pistonchi', 'piston'),
      ('Mohira Dazmolchi', 'dazmol'),
      ('Bobur Upakovkachi', 'upakovka'),
      ('Zarina Tikuvchi', 'tikuv'),
    ].indexed)
      {
        'id': i + 1,
        'filial_id': i < 7 ? 1 : 2,
        'full_name': w.$1,
        'phone': '+998 90 12${i}3 45 6$i',
        'position': w.$2,
        'is_active': i != 5,
        'hired_at': '2025-0${(i % 9) + 1}-10',
        'fired_at': null,
        'created_at': '2025-01-10T10:00:00+05:00',
      },
  ];

  static final _payrollRows = [
    for (final w in _workers)
      {
        'worker_id': w['id'],
        'full_name': w['full_name'],
        'filial_id': w['filial_id'],
        'position': w['position'],
        'is_active': w['is_active'],
        'opening_uzs': (w['id']! as int) == 4 ? -150000 : 200000,
        'qty': 300 + (w['id']! as int) * 37,
        'earned_uzs': 2800000 + (w['id']! as int) * 215000,
        'advances_uzs': 500000,
        'paid_uzs': (w['id']! as int).isEven ? 1000000 : 0,
        'closing_uzs': (w['id']! as int) == 4 ? -320000 : 2500000 + (w['id']! as int) * 215000,
      },
  ];

  static final _raw = [
    {'id': 7, 'filial_id': 1, 'name': 'Interlok', 'color': 'qora', 'weight_kg': '250.000', 'remaining_kg': '130.000', 'used_kg': '120.000', 'price_per_kg': '3.20', 'currency': 'USD', 'rate': '12198.58', 'rate_is_fallback': false, 'total_uzs': 9758864, 'date': '2026-12-01', 'note': null, 'created_at': '2026-12-01T10:00:00+05:00'},
    {'id': 8, 'filial_id': 1, 'name': 'Futer 3 nitka', 'color': "ko'k", 'weight_kg': '180.000', 'remaining_kg': '117.500', 'used_kg': '62.500', 'price_per_kg': '52000', 'currency': 'UZS', 'rate': null, 'rate_is_fallback': false, 'total_uzs': 9360000, 'date': '2026-12-03', 'note': 'Turkiya', 'created_at': '2026-12-03T10:00:00+05:00'},
    {'id': 9, 'filial_id': 1, 'name': 'Kulirka', 'color': 'oq', 'weight_kg': '300.000', 'remaining_kg': '0.000', 'used_kg': '300.000', 'price_per_kg': '38000', 'currency': 'UZS', 'rate': null, 'rate_is_fallback': false, 'total_uzs': 11400000, 'date': '2026-11-20', 'note': null, 'created_at': '2026-11-20T10:00:00+05:00'},
  ];

  static final _expenses = [
    {'id': 1, 'filial_id': 1, 'name': 'Elektr energiya', 'amount': '4200000', 'currency': 'UZS', 'rate': null, 'rate_is_fallback': false, 'amount_uzs': 4200000, 'date': '2026-12-10', 'note': 'Noyabr uchun', 'created_at': '2026-12-10T10:00:00+05:00'},
    {'id': 2, 'filial_id': 1, 'name': 'Ijara', 'amount': '800', 'currency': 'USD', 'rate': '12198.58', 'rate_is_fallback': false, 'amount_uzs': 9758864, 'date': '2026-12-05', 'note': null, 'created_at': '2026-12-05T10:00:00+05:00'},
    {'id': 3, 'filial_id': 1, 'name': 'Ip va furnitura', 'amount': '1350000', 'currency': 'UZS', 'rate': null, 'rate_is_fallback': false, 'amount_uzs': 1350000, 'date': '2026-12-02', 'note': null, 'created_at': '2026-12-02T10:00:00+05:00'},
  ];

  static final _clients = [
    {'id': 1, 'full_name': "Akmal Chorsu do'koni", 'phone': '+998 93 555 12 34', 'note': null, 'created_at': '2026-10-01T10:00:00+05:00'},
    {'id': 2, 'full_name': 'Ipak Yo\'li savdo', 'phone': '+998 97 101 22 33', 'note': 'Ulgurji', 'created_at': '2026-10-05T10:00:00+05:00'},
    {'id': 3, 'full_name': 'Sardor (Samarqand)', 'phone': null, 'note': null, 'created_at': '2026-11-11T10:00:00+05:00'},
  ];

  static final _sales = [
    _sale(18, 1, "Akmal Chorsu do'koni", '2026-12-14', 'active', [(2, 'Futbolka oversize', 120, '6.50', 'USD', 9514892)]),
    _sale(17, 2, "Ipak Yo'li savdo", '2026-12-13', 'active', [(1, 'Tuyaqushcha', 80, '85000', 'UZS', 6800000), (4, 'Sport kostyum', 20, '145000', 'UZS', 2900000)]),
    _sale(16, 3, 'Sardor (Samarqand)', '2026-12-12', 'cancelled', [(1, 'Tuyaqushcha', 10, '85000', 'UZS', 850000)]),
  ];

  static Map<String, Object?> _sale(int id, int client, String name, String date, String status,
          List<(int, String, int, String, String, int)> items) =>
      {
        'id': id,
        'client_id': client,
        'client_name': name,
        'date': date,
        'total_uzs': items.fold<int>(0, (a, b) => a + b.$6),
        'status': status,
        'note': null,
        'items': [
          for (final it in items)
            {'id': it.$1, 'model_id': it.$1, 'model_name': it.$2, 'filial_id': 1, 'qty': it.$3, 'price': it.$4, 'currency': it.$5, 'rate': null, 'rate_is_fallback': false, 'price_uzs': 0, 'amount_uzs': it.$6},
        ],
        'created_at': '${date}T12:00:00+05:00',
        'cancelled_at': null,
      };

  static final _activity = [
    {'id': 40, 'user_id': 2, 'user_name': 'Dilshod Karimov', 'role': 'head_manager', 'filial_id': 1, 'action': 'create', 'entity': 'stage_work', 'entity_id': 13, 'text': 'P-041 · Tikuv: 240 dona (Zarina Tikuvchi)', 'before': null, 'after': null, 'at': '2026-12-15T09:12:00+05:00'},
    {'id': 39, 'user_id': 4, 'user_name': 'Jasur Toshmatov', 'role': 'storekeeper', 'filial_id': 1, 'action': 'update', 'entity': 'raw_material', 'entity_id': 8, 'text': 'Xomashyo tahrirlandi: Futer 3 nitka', 'before': {'price_per_kg': '50000'}, 'after': {'price_per_kg': '52000'}, 'at': '2026-12-15T08:40:00+05:00'},
    {'id': 38, 'user_id': 5, 'user_name': 'Malika Rahimova', 'role': 'seller', 'filial_id': null, 'action': 'create', 'entity': 'sale', 'entity_id': 18, 'text': "Sotuv #18: Akmal Chorsu do'koni — 120 dona", 'before': null, 'after': null, 'at': '2026-12-14T16:05:00+05:00'},
  ];

  static Object? _stats(String name) {
    final days = [for (var d = 1; d <= 15; d++) '2026-12-${d.toString().padLeft(2, '0')}'];
    switch (name) {
      case 'overview':
        return {
          'totals': {
            'produced_qty': 3820,
            'sold_qty': 2950,
            'revenue_uzs': 412500000,
            'cost_of_goods_uzs': 268400000,
            'net_profit_uzs': 144100000,
            'raw_purchase_uzs': 186300000,
            'expenses_uzs': 38700000,
            'wages_uzs': 96500000,
            'simple_profit_uzs': 91000000,
          },
        };
      case 'production':
        return {
          'by_day': [for (final (i, d) in days.indexed) {'date': d, 'qty': 180 + (i * 37) % 160}],
          'waiting_by_stage': {'overlok': 0, 'tikuv': 120, 'raspa': 116, 'chistka': 60, 'piston': 0, 'dazmol': 220, 'upakovka': 200},
          'by_model': [
            {'model_name': 'Futbolka oversize', 'qty': 1820},
            {'model_name': 'Tuyaqushcha', 'qty': 1240},
            {'model_name': "Pijama to'plam", 'qty': 760},
          ],
          'by_stage': [
            {'stage': 'raspa', 'brak': 14},
            {'stage': 'tikuv', 'brak': 6},
          ],
        };
      case 'workers':
        return {
          'ranking': [
            for (final r in _payrollRows)
              {'full_name': r['full_name'], 'position': r['position'], 'filial_id': r['filial_id'], 'qty': r['qty'], 'earned_uzs': r['earned_uzs'], 'advances_uzs': r['advances_uzs']},
          ],
          'idle_active_workers': [
            {'full_name': 'Aziz Pistonchi', 'position': 'piston', 'filial_id': 1},
          ],
        };
      case 'stock':
        return {
          'raw_materials': [
            {'filial_id': 1, 'filial_name': '1-filial', 'remaining_kg': '247.500', 'remaining_uzs': 12400000},
            {'filial_id': 2, 'filial_name': '2-filial', 'remaining_kg': '88.000', 'remaining_uzs': 4300000},
          ],
          'finished': [
            {'model_name': 'Futbolka oversize', 'filial_name': '1-filial', 'qty': 1180, 'finished_value_uzs': 38200000},
            {'model_name': 'Tuyaqushcha', 'filial_name': '1-filial', 'qty': 420, 'finished_value_uzs': 16700000},
          ],
        };
      case 'sales':
        return {
          'by_day': [for (final (i, d) in days.indexed) {'date': d, 'qty': 120 + (i * 53) % 150, 'amount_uzs': 18000000 + (i * 7300000) % 21000000}],
          'by_model': [
            {'model_name': 'Futbolka oversize', 'qty': 1650, 'amount_uzs': 130800000},
            {'model_name': 'Tuyaqushcha', 'qty': 980, 'amount_uzs': 83300000},
          ],
          'by_client': [
            {'client_name': "Akmal Chorsu do'koni", 'qty': 1420, 'amount_uzs': 121000000},
            {'client_name': "Ipak Yo'li savdo", 'qty': 1100, 'amount_uzs': 98500000},
          ],
        };
      case 'finance':
        return {
          'by_filial_month': [
            for (final (i, m) in ['2026-09', '2026-10', '2026-11', '2026-12'].indexed)
              {'month': m, 'raw_purchase_uzs': 150000000 + i * 12000000, 'expenses_uzs': 31000000 + i * 2500000, 'wages_uzs': 82000000 + i * 4800000, 'advances_uzs': 9000000, 'revenue_uzs': 330000000 + i * 27000000},
          ],
          'expenses_by_name': [
            {'name': 'Ijara', 'amount_uzs': 19500000},
            {'name': 'Elektr energiya', 'amount_uzs': 12600000},
          ],
        };
      case 'profit':
        return {
          'totals': {'qty': 2950, 'revenue_uzs': 412500000, 'cost_uzs': 268400000, 'profit_uzs': 144100000, 'margin_percent': 35},
          'by_model': [
            {'model_name': 'Futbolka oversize', 'qty': 1650, 'revenue_uzs': 230800000, 'cost_uzs': 151000000, 'profit_uzs': 79800000},
            {'model_name': 'Tuyaqushcha', 'qty': 980, 'revenue_uzs': 133300000, 'cost_uzs': 88400000, 'profit_uzs': 44900000},
          ],
          'by_filial': [
            {'filial_id': 1, 'filial_name': '1-filial', 'qty': 2400, 'revenue_uzs': 340000000, 'cost_uzs': 220000000, 'profit_uzs': 120000000},
          ],
          'by_day': [for (final (i, d) in days.indexed) {'date': d, 'profit_uzs': 6000000 + (i * 2900000) % 9000000}],
        };
      case 'batch-costs':
        return [
          for (final b in _batches.where((b) => b['model_id'] != null))
            {
              'batch_id': b['id'],
              'code': b['code'],
              'model_name': b['model_name'],
              'filial_id': b['filial_id'],
              ...(_batchDetail(b, withCost: true)['cost']! as Map<String, Object?>),
            },
        ];
    }
    return <String, Object?>{};
  }

  Map<String, Object?> _error(String code, String message) => {
        'error': {'code': code, 'message': message, 'details': null},
      };

  @override
  void close({bool force = false}) {}
}
