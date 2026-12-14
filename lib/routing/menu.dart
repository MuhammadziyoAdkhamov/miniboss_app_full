import 'package:flutter/material.dart';

import '../core/auth/access.dart';
import '../core/domain/enums.dart';

/// Menyudagi bitta bo'lim.
class NavItem {
  const NavItem(this.section, this.path, this.icon, this.selectedIcon);

  final Section section;
  final String path;
  final IconData icon;
  final IconData selectedIcon;
}

const _home = NavItem(Section.home, '/home', Icons.home_outlined, Icons.home);
const _stats =
    NavItem(Section.stats, '/stats', Icons.insights_outlined, Icons.insights);
const _production = NavItem(Section.production, '/production',
    Icons.precision_manufacturing_outlined, Icons.precision_manufacturing);
const _warehouse = NavItem(
    Section.warehouse, '/warehouse', Icons.warehouse_outlined, Icons.warehouse);
const _materials = NavItem(Section.materials, '/materials',
    Icons.inventory_2_outlined, Icons.inventory_2);
const _expenses = NavItem(Section.expenses, '/expenses',
    Icons.receipt_long_outlined, Icons.receipt_long);
const _finished = NavItem(Section.finished, '/finished',
    Icons.checkroom_outlined, Icons.checkroom);
const _workers =
    NavItem(Section.workers, '/workers', Icons.groups_outlined, Icons.groups);
const _models =
    NavItem(Section.models, '/models', Icons.style_outlined, Icons.style);
const _payroll = NavItem(
    Section.payroll, '/payroll', Icons.payments_outlined, Icons.payments);
const _sales = NavItem(Section.sales, '/sales', Icons.point_of_sale_outlined,
    Icons.point_of_sale);
const _sellerStock = NavItem(Section.sellerStock, '/stock',
    Icons.sell_outlined, Icons.sell);
const _customers = NavItem(Section.customers, '/customers',
    Icons.person_search_outlined, Icons.person_search);
const _users = NavItem(Section.users, '/users',
    Icons.manage_accounts_outlined, Icons.manage_accounts);
const _activity =
    NavItem(Section.activity, '/activity', Icons.history_outlined, Icons.history);

/// Rol menyusi (TZ "Rollar va menyu" jadvali). Birinchi element — bosh ekran.
///
/// Managerning bosh ekrani — Ishlab chiqarish (tepasida ochiq partiyalar,
/// kutayotgan dona, bugungi ish), sotuvchiniki — Sotuv (zaxira, bugungi
/// sotuv), omborchiniki — Ombor xulosasi (`/home`).
List<NavItem> menuFor(Role role) => switch (role) {
      Role.boss => const [
          _stats,
          _production,
          _warehouse,
          _workers,
          _models,
          _payroll,
          _sales,
          _users,
          _activity,
        ],
      Role.headManager => const [
          _production,
          _workers,
          _models,
          _payroll,
          _warehouse,
          _activity,
        ],
      Role.assistantManager => const [
          _production,
          _workers,
          _models,
          _payroll,
          _materials,
          _expenses,
          _finished,
        ],
      Role.storekeeper => const [
          _home,
          _materials,
          _expenses,
          _finished,
          _models,
        ],
      Role.seller => const [
          _sales,
          _sellerStock,
          _customers,
        ],
    };

/// Kirgandan keyin ochiladigan sahifa.
String homePathFor(Role role) => menuFor(role).first.path;

/// Yo'l qaysi bo'limga tegishli.
Section? sectionForPath(String path) {
  const all = [
    _home,
    _stats,
    _production,
    _warehouse,
    _materials,
    _expenses,
    _finished,
    _workers,
    _models,
    _payroll,
    _sales,
    _sellerStock,
    _customers,
    _users,
    _activity,
  ];
  for (final item in all) {
    if (path == item.path || path.startsWith('${item.path}/')) {
      return item.section;
    }
  }
  return null;
}
