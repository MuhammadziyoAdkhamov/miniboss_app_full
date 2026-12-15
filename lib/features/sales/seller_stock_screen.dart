import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/auth/access.dart';
import '../../core/domain/enums.dart';
import '../../core/format/format.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/theme.dart';
import '../../core/ui/widgets/common.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import '../../core/ui/widgets/states.dart';
import 'sales_models.dart';
import 'sales_providers.dart';
import 'sales_repository.dart';

/// Zaxiram va narxlar: model, dona, narx. Narx qo'yilmagan bo'lsa —
/// "Narx qo'yilmagan" belgisi. Modelga bosilsa, Narx* va Valyuta*.
class SellerStockScreen extends ConsumerWidget {
  const SellerStockScreen({super.key});

  Future<void> _setPrice(BuildContext context, WidgetRef ref, SellerStock s) async {
    final saved = await openFormPanel<bool>(
      context,
      asSheet: true,
      title: s.modelName,
      builder: (_) => PriceForm(stock: s),
    );
    if (saved == true) ref.invalidate(sellerStockProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final value = ref.watch(sellerStockProvider);
    final canEdit = ref.watch(accessProvider(Section.sellerStock)) == Access.edit;
    return SectionScaffold(
      section: Section.sellerStock,
      title: l10n.navSellerStock,
      body: AsyncView(
        value: value,
        onRetry: () => ref.invalidate(sellerStockProvider),
        isEmpty: (list) => list.isEmpty,
        empty: EmptyView(text: l10n.emptyStock, icon: Icons.inventory_outlined),
        builder: (items) => RefreshIndicator(
          onRefresh: () => ref.refresh(sellerStockProvider.future),
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final s = items[i];
              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  leading: ModelImage(url: s.imageUrl, name: s.modelName, size: 52),
                  title: Text(s.modelName),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: s.hasPrice
                          ? Text(
                              Fmt.money(s.price!, s.currency),
                              style: AppTheme.number(context, size: 16),
                            )
                          : StatusBadge(
                              l10n.priceNotSet,
                              color: AppTheme.danger,
                              icon: Icons.sell_outlined,
                            ),
                    ),
                  ),
                  trailing: Text(Fmt.pcs(s.qty), style: AppTheme.number(context)),
                  onTap: canEdit ? () => _setPrice(context, ref, s) : null,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Narx formasi: Narx*, Valyuta*.
class PriceForm extends ConsumerStatefulWidget {
  const PriceForm({super.key, required this.stock});

  final SellerStock stock;

  @override
  ConsumerState<PriceForm> createState() => _PriceFormState();
}

class _PriceFormState extends ConsumerState<PriceForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final _price = TextEditingController(text: Fmt.editable(widget.stock.price));
  late Currency _currency = widget.stock.currency;

  @override
  void dispose() {
    _price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormScaffold(
      onChanged: resetIdempotencyKey,
      formKey: _formKey,
      saveLabel: l10n.save,
      submitting: submitting,
      onSave: () {
        if (!_formKey.currentState!.validate()) return;
        submit(
          (key) => ref.read(salesRepositoryProvider).setPrice(
                widget.stock.modelId,
                price: Fmt.parse(_price.text)!,
                currency: _currency,
                key: key,
              ),
        );
      },
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: NumberInput(
                controller: _price,
                label: l10n.price,
                required: true,
                autofocus: true,
                decimals: _currency == Currency.usd ? 2 : 0,
                serverError: serverError('price'),
              ),
            ),
            const SizedBox(width: 12),
            CurrencySwitch(
              value: _currency,
              onChanged: (c) => setState(() => _currency = c),
            ),
          ],
        ),
      ],
    );
  }
}
