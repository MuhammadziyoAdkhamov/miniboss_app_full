import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/enums.dart';
import 'auth_controller.dart';
import 'session.dart';

/// Ilova bo'limlari.
enum Section {
  home,
  stats,
  production,
  warehouse,
  materials,
  expenses,
  finished,
  workers,
  models,
  payroll,
  sales,
  sellerStock,
  customers,
  users,
  activity,
}

/// Bo'limga kirish darajasi.
enum Access {
  /// Qo'shish, tahrirlash, o'chirish mumkin.
  edit,

  /// Faqat ko'rish: qo'shish tugmalari va bosib turish menyusi yo'q.
  view,

  /// Boshliq "Hammasi" ni tanlagan — yozish uchun filial tanlash kerak.
  pickBranch,

  /// Bo'lim bu rolga ko'rinmaydi.
  none,
}

/// Filial tanlovi. Boshliqda `null` — "Hammasi".
class SelectedBranch extends Notifier<int?> {
  @override
  int? build() {
    final auth = ref.watch(authControllerProvider);
    if (auth is! SignedIn) return null;
    return switch (auth.me.role) {
      Role.boss => null,
      Role.headManager => Branch.mainId,
      _ => auth.me.branchId,
    };
  }

  void select(int? branchId) {
    final auth = ref.read(authControllerProvider);
    if (auth is! SignedIn) return;
    if (!canSelectBranch(auth.me.role)) return;
    if (auth.me.role == Role.headManager && branchId == null) return;
    state = branchId;
  }
}

final selectedBranchProvider =
    NotifierProvider<SelectedBranch, int?>(SelectedBranch.new);

/// Tepada filial tanlash faqat boshliq va bosh managerda bor.
bool canSelectBranch(Role role) =>
    role == Role.boss || role == Role.headManager;

/// Bo'limga kirish darajasi — rol va tanlangan filialdan hisoblanadi.
/// Server ham ruxsatni tekshiradi; bu faqat UI ni to'g'ri ko'rsatish uchun.
Access accessFor(Role role, Section section, int? branchId) {
  const branchScoped = {
    Section.production,
    Section.warehouse,
    Section.materials,
    Section.expenses,
    Section.finished,
    Section.workers,
    Section.payroll,
  };
  switch (role) {
    case Role.boss:
      switch (section) {
        case Section.stats:
        case Section.activity:
        case Section.sales:
          return Access.view;
        case Section.models:
        case Section.users:
          return Access.edit;
        case Section.home:
        case Section.sellerStock:
        case Section.customers:
          return Access.none;
        default:
          if (branchScoped.contains(section)) {
            return branchId == null ? Access.pickBranch : Access.edit;
          }
          return Access.none;
      }
    case Role.headManager:
      final readOnly = branchId != Branch.mainId;
      switch (section) {
        case Section.home:
          return Access.view;
        case Section.production:
        case Section.workers:
        case Section.models:
        case Section.payroll:
          return readOnly ? Access.view : Access.edit;
        case Section.warehouse:
        case Section.materials:
        case Section.expenses:
        case Section.finished:
        case Section.activity:
          return Access.view;
        default:
          return Access.none;
      }
    case Role.assistantManager:
      switch (section) {
        case Section.home:
          return Access.view;
        case Section.production:
        case Section.workers:
        case Section.models:
        case Section.payroll:
        case Section.materials:
        case Section.expenses:
        case Section.finished:
          return Access.edit;
        default:
          return Access.none;
      }
    case Role.storekeeper:
      switch (section) {
        case Section.home:
          return Access.view;
        case Section.materials:
        case Section.expenses:
        case Section.finished:
          return Access.edit;
        case Section.models:
          return Access.view;
        default:
          return Access.none;
      }
    case Role.seller:
      switch (section) {
        case Section.home:
          return Access.view;
        case Section.sales:
        case Section.sellerStock:
        case Section.customers:
          return Access.edit;
        default:
          return Access.none;
      }
  }
}

/// Joriy foydalanuvchi uchun bo'lim darajasi.
final accessProvider = Provider.family<Access, Section>((ref, section) {
  final auth = ref.watch(authControllerProvider);
  if (auth is! SignedIn) return Access.none;
  final branch = ref.watch(selectedBranchProvider);
  return accessFor(auth.me.role, section, branch);
});
