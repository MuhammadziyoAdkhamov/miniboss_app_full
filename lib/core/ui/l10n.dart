import 'package:flutter/widgets.dart';

import '../../l10n/app_localizations.dart';
import '../auth/access.dart';
import '../domain/enums.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// Enum → matn. Matnlar ARB faylda.
extension EnumLabels on AppLocalizations {
  String role(Role r) => switch (r) {
        Role.boss => roleBoss,
        Role.headManager => roleHeadManager,
        Role.assistantManager => roleAssistantManager,
        Role.storekeeper => roleStorekeeper,
        Role.seller => roleSeller,
      };

  String stage(Stage s) => switch (s) {
        Stage.bichuv => stageBichuv,
        Stage.overlok => stageOverlok,
        Stage.tikuv => stageTikuv,
        Stage.raspa => stageRaspa,
        Stage.chistka => stageChistka,
        Stage.piston => stagePiston,
        Stage.dazmol => stageDazmol,
        Stage.upakovka => stageUpakovka,
      };

  String position(Position p) => switch (p) {
        Position.bichuvchi => posBichuvchi,
        Position.overlokchi => posOverlokchi,
        Position.tikuvchi => posTikuvchi,
        Position.raspachi => posRaspachi,
        Position.chistkachi => posChistkachi,
        Position.pistonchi => posPistonchi,
        Position.dazmolchi => posDazmolchi,
        Position.upakovkachi => posUpakovkachi,
      };

  String currencyName(Currency c) => c == Currency.usd ? currencyUsd : currencyUzs;

  String section(Section s, {Role? role}) => switch (s) {
        Section.home => role == Role.storekeeper ? navWarehouse : navHome,
        Section.stats => navStats,
        Section.production => navProduction,
        Section.warehouse => navWarehouse,
        Section.materials => navMaterials,
        Section.expenses => navExpenses,
        Section.finished => navFinished,
        Section.workers => navWorkers,
        Section.models => navModels,
        Section.payroll => navPayroll,
        Section.sales => navSales,
        Section.sellerStock => navSellerStock,
        Section.customers => navCustomers,
        Section.users => navUsers,
        Section.activity =>
          role == Role.headManager ? navAssistantsActivity : navActivity,
      };

  /// Pastki menyu uchun qisqa nom (bir qatorga sig'adi). Ekran sarlavhasi
  /// va "Yana" ro'yxati to'liq nomni ([section]) ishlatadi.
  String tabLabel(Section s, {Role? role}) => switch (s) {
        Section.production => tabProduction,
        Section.finished => tabFinished,
        Section.sellerStock => tabSellerStock,
        _ => section(s, role: role),
      };

  /// `2026-12` → `Dekabr 2026`.
  String monthLabel(DateTime month) {
    final names = monthNames.split(',');
    return '${names[month.month - 1]} ${month.year}';
  }

  /// `2026-12` → `Dek`.
  String monthShort(int month) => monthNames.split(',')[month - 1].substring(0, 3);
}
