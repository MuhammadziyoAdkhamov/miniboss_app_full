import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/access.dart';
import '../../core/ui/l10n.dart';
import '../../core/ui/widgets/fields.dart';
import '../../core/ui/widgets/form_panel.dart';
import '../../core/ui/widgets/item_actions.dart';
import '../../core/ui/widgets/paged_list.dart';
import '../../core/ui/widgets/section_scaffold.dart';
import 'sales_models.dart';
import 'sales_providers.dart';
import 'sales_repository.dart';
import 'sales_screen.dart';

/// Mijozlar: ism, telefon. Mijozga bosilsa — sotuvlar tarixi.
class CustomersScreen extends ConsumerStatefulWidget {
  const CustomersScreen({super.key});

  @override
  ConsumerState<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends ConsumerState<CustomersScreen> {
  final _controller = PagedController();
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    _search.dispose();
    super.dispose();
  }

  Future<void> _openForm([Customer? c]) async {
    final l10n = context.l10n;
    final saved = await openFormPanel<Object>(
      context,
      title: c == null ? l10n.newCustomer : c.name,
      builder: (_) => CustomerForm(customer: c),
    );
    if (saved != null) _controller.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canEdit = ref.watch(accessProvider(Section.customers)) == Access.edit;
    return SectionScaffold(
      section: Section.customers,
      title: l10n.navCustomers,
      onAdd: _openForm,
      addLabel: l10n.newCustomer,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              controller: _search,
              decoration: InputDecoration(
                hintText: l10n.searchCustomer,
                prefixIcon: const Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _query = v.trim()),
            ),
          ),
          Expanded(
            child: PagedListView<Customer>(
              controller: _controller,
              filterKey: _query,
              emptyText: l10n.emptyCustomers,
              emptyActionLabel: canEdit ? l10n.newCustomer : null,
              onEmptyAction: canEdit ? _openForm : null,
              fetch: (page) => ref
                  .read(salesRepositoryProvider)
                  .customers(page: page, query: _query),
              itemBuilder: (context, c) => Card(
                child: ListTile(
                  leading: CircleAvatar(child: Text(c.name.characters.first)),
                  title: Text(c.name),
                  subtitle: c.phone == null ? null : Text(c.phone!),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/customers/${c.id}'),
                  // Backendda mijozni o'chirish yo'q — faqat tahrirlash.
                  onLongPress: canEdit
                      ? () => showItemActions(
                            context,
                            title: c.name,
                            onEdit: () => _openForm(c),
                          )
                      : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Mijoz formasi: Ism*, Telefon.
class CustomerForm extends ConsumerStatefulWidget {
  const CustomerForm({super.key, this.customer, this.returnCreated = false});

  final Customer? customer;

  /// `true` bo'lsa yaratilgan [Customer] qaytariladi (sotuv 1-qadami).
  final bool returnCreated;

  @override
  ConsumerState<CustomerForm> createState() => _CustomerFormState();
}

class _CustomerFormState extends ConsumerState<CustomerForm> with FormSubmitMixin {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.customer?.name);
  late final _phone = TextEditingController(text: widget.customer?.phone);

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(salesRepositoryProvider);
    final name = _name.text.trim();
    final phone = _phone.text.trim().isEmpty ? null : _phone.text.trim();
    Customer? created;
    final ok = await submit((key) async {
      final id = widget.customer?.id;
      if (id == null) {
        created = await repo.createCustomer(name: name, phone: phone, key: key);
      } else {
        await repo.updateCustomer(id, name: name, phone: phone, key: key);
      }
    }, popOnSuccess: false);
    if (!ok || !mounted) return;
    Navigator.of(context).pop<Object>(widget.returnCreated && created != null ? created : true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FormScaffold(
      onChanged: resetIdempotencyKey,
      formKey: _formKey,
      saveLabel: l10n.save,
      submitting: submitting,
      onSave: _save,
      children: [
        TextInput(
          controller: _name,
          label: l10n.customerName,
          required: true,
          autofocus: true,
          serverError: serverError('full_name'),
          onChanged: (_) => clearServerError('full_name'),
        ),
        TextInput(
          controller: _phone,
          label: l10n.phone,
          keyboardType: TextInputType.phone,
        ),
      ],
    );
  }
}

/// Mijozning sotuvlar tarixi.
class CustomerScreen extends ConsumerWidget {
  const CustomerScreen({super.key, required this.customerId});

  final int customerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final customer = ref.watch(customerProvider(customerId));
    final title = customer.hasValue ? customer.requireValue.name : l10n.navCustomers;
    return SectionScaffold(
      section: Section.customers,
      title: title,
      showBranchPicker: false,
      body: PagedListView<Sale>(
        header: customer.hasValue && customer.requireValue.phone != null
            ? ListTile(
                leading: const Icon(Icons.phone_outlined),
                title: Text(customer.requireValue.phone!),
              )
            : null,
        emptyText: l10n.emptySales,
        fetch: (page) => ref
            .read(salesRepositoryProvider)
            .sales(page: page, customerId: customerId),
        itemBuilder: (context, s) => SaleTile(sale: s),
      ),
    );
  }
}
