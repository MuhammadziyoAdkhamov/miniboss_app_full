import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/enums.dart';
import '../../core/network/api_client.dart';
import '../../core/network/json.dart';
import '../../core/network/providers.dart';
import 'sales_models.dart';

class SalesRepository {
  SalesRepository(this._api);

  final ApiClient _api;

  Future<List<SellerStock>> stock() async =>
      (await _api.getList('/seller/stock')).map(SellerStock.fromJson).toList();

  Future<void> setPrice(
    int modelId, {
    required double price,
    required Currency currency,
    required String key,
  }) =>
      _api.put(
        '/seller/prices/$modelId',
        idempotencyKey: key,
        data: {'price': price, 'currency': currency.wire},
      );

  Future<PageResult<Customer>> customers({
    required int page,
    String? query,
    int limit = ApiClient.pageSize,
  }) =>
      _api.getPage(
        '/clients',
        page: page,
        limit: limit,
        fromJson: Customer.fromJson,
        query: {'q': query},
      );

  Future<Customer> customer(int id) async =>
      Customer.fromJson(await _api.get('/clients/$id'));

  Future<Customer> createCustomer({
    required String name,
    required String? phone,
    required String key,
  }) async {
    final json = await _api.post(
      '/clients',
      idempotencyKey: key,
      data: {'full_name': name, 'phone': phone},
    );
    return Customer.fromJson(json);
  }

  Future<void> updateCustomer(
    int id, {
    required String name,
    required String? phone,
    required String key,
  }) =>
      _api.patch(
        '/clients/$id',
        idempotencyKey: key,
        data: {'full_name': name, 'phone': phone},
      );

  Future<PageResult<Sale>> sales({
    required int page,
    int? customerId,
  }) =>
      _api.getPage(
        '/sales',
        page: page,
        fromJson: Sale.fromJson,
        query: {'client_id': customerId},
      );

  Future<Sale> createSale({
    required int customerId,
    required DateTime date,
    required List<SaleLineInput> lines,
    required String key,
  }) async {
    final json = await _api.post(
      '/sales',
      idempotencyKey: key,
      data: {
        'client_id': customerId,
        'date': dateOnly(date),
        'items': [for (final l in lines) l.toJson()],
      },
    );
    return Sale.fromJson(json);
  }

  Future<void> cancelSale(int id) => _api.post('/sales/$id/cancel');

  /// Sotuvchi bosh ekrani: zaxira (dona) va bugungi sotuv (dona, so'm).
  Future<({int stock, int todayQty, double todayUzs})> sellerSummary() async {
    final stock = await this.stock();
    final today = dateOnly(DateTime.now());
    final sales = await _api.getAll(
      '/sales',
      query: {'status': 'active', 'from': today, 'to': today},
    );
    var qty = 0;
    var uzs = 0.0;
    for (final s in sales.map(Sale.fromJson)) {
      qty += s.totalQty;
      uzs += s.totalUzs;
    }
    return (
      stock: stock.fold<int>(0, (a, b) => a + b.qty),
      todayQty: qty,
      todayUzs: uzs,
    );
  }
}

final salesRepositoryProvider = Provider<SalesRepository>(
  (ref) => SalesRepository(ref.watch(apiClientProvider)),
);
