import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/states.dart';
import '../warehouse/warehouse_providers.dart';
import 'customers_screen.dart';
import 'sales_models.dart';
import 'sales_providers.dart';
import 'sales_repository.dart';

class _SaleRow {
  SellerStock? item;
  final qty = TextEditingController();
  final price = TextEditingController();
  Currency currency = Currency.uzs;

  void dispose() {
    qty.dispose();
    price.dispose();
  }
}

/// Sotuv uch qadamda:
/// 1. Mijoz tanlanadi (qidiruv bilan) yoki "+ Yangi mijoz".
/// 2. Model* va Soni* qatorlari. Soni zaxiradan oshmaydi, narx sotuvchi
///    narxidan olinadi va uni o'zgartirish mumkin.
/// 3. Jami so'mda (dollar narxlar kurs bo'yicha), keyin "Saqlash".
class SaleWizardScreen extends ConsumerStatefulWidget {
  const SaleWizardScreen({super.key});

  @override
  ConsumerState<SaleWizardScreen> createState() => _SaleWizardScreenState();
}

class _SaleWizardScreenState extends ConsumerState<SaleWizardScreen>
    with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  final _search = TextEditingController();
  final _rows = [_SaleRow()];
  int _step = 0;
  String _query = '';
  Customer? _customer;
  final DateTime _date = DateTime.now();

  @override
  void dispose() {
    _search.dispose();
    for (final r in _rows) {
      r.dispose();
    }
    super.dispose();
  }

  int _available(int i) {
    final item = _rows[i].item;
    if (item == null) return 0;
    var used = 0;
    for (var j = 0; j < _rows.length; j++) {
      if (j != i && _rows[j].item?.modelId == item.modelId) {
        used += Fmt.parseInt(_rows[j].qty.text) ?? 0;
      }
    }
    return item.qty - used;
  }

  bool get _linesValid {
    for (var i = 0; i < _rows.length; i++) {
      final r = _rows[i];
      final q = Fmt.parseInt(r.qty.text) ?? 0;
      final p = Fmt.parse(r.price.text) ?? 0;
      if (r.item == null || q <= 0 || p <= 0 || q > _available(i)) return false;
    }
    return true;
  }

  double _lineUzs(_SaleRow r, double rate) {
    final q = Fmt.parseInt(r.qty.text) ?? 0;
    final p = Fmt.parse(r.price.text) ?? 0;
    return q * (r.currency == Currency.usd ? p * rate : p);
  }

  Future<void> _addCustomer() async {
    final l10n = context.l10n;
    final created = await openFormPanel<Customer>(
      context,
      title: l10n.newCustomer,
      builder: (_) => const CustomerForm(returnCreated: true),
    );
    if (created != null && mounted) {
      setState(() => _customer = created);
      ref.invalidate(customerSearchProvider);
    }
  }

  Future<void> _save() async {
    await submit(
      (key) => ref.read(salesRepositoryProvider).createSale(
            customerId: _customer!.id,
            date: _date,
            lines: [
              for (final r in _rows)
                SaleLineInput(
                  modelId: r.item!.modelId,
                  qty: Fmt.parseInt(r.qty.text)!,
                  price: Fmt.parse(r.price.text)!,
                  currency: r.currency,
                ),
            ],
            key: key,
          ),
      successMessage: context.l10n.soldMessage,
      // Qatorlar Form.onChanged ga kirmaydi — o'zgarsa, yangi kalit.
      fingerprint: () => [
        _customer?.id,
        _date.toIso8601String(),
        for (final r in _rows)
          '${r.item?.modelId}|${r.qty.text}|${r.price.text}|${r.currency}',
      ].join(';'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final steps = [l10n.stepCustomer, l10n.stepProducts, l10n.stepTotal];
    final canNext = switch (_step) {
      0 => _customer != null,
      1 => _linesValid,
      _ => true,
    };
    return Scaffold(
      appBar: AppBar(title: Text(l10n.newSale)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              children: [
                _StepHeader(steps: steps, current: _step),
                const Divider(),
                Expanded(
                  child: switch (_step) {
                    0 => _customerStep(),
                    1 => _linesStep(),
                    _ => _totalStep(),
                  },
                ),
                DecoratedBox(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(top: BorderSide(color: AppColors.separator)),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    child: Row(
                      children: [
                        if (_step > 0) ...[
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(minimumSize: const Size(0, 52)),
                              onPressed: submitting ? null : () => setState(() => _step--),
                              child: Text(l10n.back),
                            ),
                          ),
                          const SizedBox(width: 12),
                        ],
                        Expanded(
                          flex: 2,
                          child: _step < 2
                              ? FilledButton(
                                  onPressed: canNext ? () => setState(() => _step++) : null,
                                  child: Text(l10n.next),
                                )
                              : SaveButton(
                                  label: l10n.save,
                                  loading: submitting,
                                  onPressed: _linesValid ? _save : null,
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _customerStep() {
    final l10n = context.l10n;
    final results = ref.watch(customerSearchProvider(_query));
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _search,
                  decoration: InputDecoration(
                    hintText: l10n.searchCustomer,
                    prefixIcon: const Icon(Icons.search),
                  ),
                  onChanged: (v) => setState(() => _query = v.trim()),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton.tonalIcon(
                style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
                onPressed: _addCustomer,
                icon: const Icon(Icons.person_add_alt_1),
                label: Text(l10n.newCustomer),
              ),
            ],
          ),
        ),
        if (_customer != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: ListTile(
                leading: const Icon(Icons.check_circle),
                title: Text(_customer!.name),
                subtitle: _customer!.phone == null ? null : Text(_customer!.phone!),
              ),
            ),
          ),
        Expanded(
          child: AsyncView(
            value: results,
            onRetry: () => ref.invalidate(customerSearchProvider(_query)),
            isEmpty: (list) => list.isEmpty,
            empty: EmptyView(
              text: l10n.emptyCustomers,
              actionLabel: l10n.newCustomer,
              onAction: _addCustomer,
            ),
            builder: (list) => ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              itemBuilder: (_, i) {
                final c = list[i];
                final selected = c.id == _customer?.id;
                return Card(
                  child: ListTile(
                    selected: selected,
                    leading: Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off),
                    title: Text(c.name),
                    subtitle: c.phone == null ? null : Text(c.phone!),
                    onTap: () => setState(() => _customer = c),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _linesStep() {
    final l10n = context.l10n;
    final stock = ref.watch(sellerStockProvider);
    return AsyncView(
      value: stock,
      onRetry: () => ref.invalidate(sellerStockProvider),
      isEmpty: (list) => list.isEmpty,
      empty: EmptyView(text: l10n.emptyStock),
      builder: (items) => Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (var i = 0; i < _rows.length; i++) _lineRow(i, items),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                onPressed: () => setState(() => _rows.add(_SaleRow())),
                icon: const Icon(Icons.add),
                label: Text(l10n.addModelRow),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _lineRow(int i, List<SellerStock> items) {
    final l10n = context.l10n;
    final row = _rows[i];
    final available = _available(i);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: PickerField<SellerStock>(
                      label: l10n.model,
                      value: row.item,
                      items: items,
                      itemLabel: (s) => s.modelName,
                      itemSubtitle: (s) => s.hasPrice
                          ? '${Fmt.pcs(s.qty)} · ${Fmt.money(s.price!, s.currency)}'
                          : '${Fmt.pcs(s.qty)} · ${l10n.priceNotSet}',
                      // Narxi qo'yilmagan modelni sotib bo'lmaydi.
                      isItemEnabled: (s) => s.hasPrice,
                      serverError: serverError('items.$i.model_id'),
                      onChanged: (s) => setState(() {
                        row.item = s;
                        row.currency = s.currency;
                        row.price.text = Fmt.editable(s.price);
                      }),
                    ),
                  ),
                  if (_rows.length > 1)
                    IconButton(
                      tooltip: l10n.removeRow,
                      onPressed: () => setState(() => _rows.removeAt(i).dispose()),
                      icon: const Icon(Icons.close),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: NumberInput(
                      controller: row.qty,
                      label: l10n.count,
                      required: true,
                      max: row.item == null ? null : available,
                      limitText: row.item == null
                          ? null
                          : l10n.stockLabel(Fmt.pcs(available)),
                      serverError: serverError('items.$i.qty'),
                      onChanged: (_) => setState(() => clearServerError('items.$i.qty')),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: NumberInput(
                      controller: row.price,
                      label: '${l10n.price} (${l10n.currencyName(row.currency)})',
                      required: true,
                      decimals: row.currency == Currency.usd ? 2 : 0,
                      serverError: serverError('items.$i.price'),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _totalStep() {
    final l10n = context.l10n;
    final hasUsd = _rows.any((r) => r.currency == Currency.usd);
    final rateValue = ref.watch(rateProvider(rateKey(_date)));
    final rate = rateValue.hasValue ? rateValue.requireValue.usdToUzs : null;
    if (hasUsd && rate == null) {
      return AsyncView(
        value: rateValue,
        onRetry: () => ref.invalidate(rateProvider(rateKey(_date))),
        builder: (_) => const SizedBox.shrink(),
      );
    }
    final r = rate ?? 1;
    final total = _rows.fold(0.0, (sum, row) => sum + _lineUzs(row, r));
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(_customer?.name ?? '—'),
            subtitle: Text(Fmt.date(_date)),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              for (final row in _rows)
                ListTile(
                  title: Text(row.item?.modelName ?? '—'),
                  subtitle: Text(
                    '${row.qty.text} × ${Fmt.money(Fmt.parse(row.price.text) ?? 0, row.currency)}'
                    '${row.currency == Currency.usd ? ' · ${l10n.rateLine(Fmt.decimal(r, fixed: true))}' : ''}',
                  ),
                  trailing: Text(Fmt.uzs(_lineUzs(row, r)), style: AppTheme.number(context, size: 17)),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: Text(l10n.total, style: Theme.of(context).textTheme.titleLarge)),
            Text(Fmt.uzs(total), style: AppTheme.number(context, size: 26)),
          ],
        ),
        if (serverErrors.isNotEmpty) ...[
          const SizedBox(height: 12),
          for (final e in serverErrors.values)
            Text(e, style: TextStyle(color: Theme.of(context).colorScheme.error, fontSize: 16)),
        ],
      ],
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({required this.steps, required this.current});

  final List<String> steps;
  final int current;

  /// Teng kenglikdagi qismlar: ustida chiziq (o'tilgan — ko'k), ostida
  /// "1. Mijoz" — tor ekranda ham nom to'liq ko'rinadi.
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${current + 1} / ${steps.length}: ${steps[current]}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
        child: Row(
          children: [
            for (var i = 0; i < steps.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      height: 5,
                      decoration: BoxDecoration(
                        color: i <= current ? AppColors.primary : AppColors.separator,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${i + 1}. ${steps[i]}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: i == current ? FontWeight.w700 : FontWeight.w500,
                        color: i <= current ? AppColors.ink : AppColors.ink2,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
