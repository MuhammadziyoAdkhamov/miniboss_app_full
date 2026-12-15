import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_uz.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('uz')];

  /// No description provided for @appTitle.
  ///
  /// In uz, this message translates to:
  /// **'MINIBOSS TIKUVSEX'**
  String get appTitle;

  /// No description provided for @loading.
  ///
  /// In uz, this message translates to:
  /// **'Yuklanmoqda'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In uz, this message translates to:
  /// **'Qayta urinish'**
  String get retry;

  /// No description provided for @add.
  ///
  /// In uz, this message translates to:
  /// **'Qo\'shish'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In uz, this message translates to:
  /// **'Tahrirlash'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In uz, this message translates to:
  /// **'O\'chirish'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In uz, this message translates to:
  /// **'Bekor qilish'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In uz, this message translates to:
  /// **'Yopish'**
  String get close;

  /// No description provided for @save.
  ///
  /// In uz, this message translates to:
  /// **'Saqlash'**
  String get save;

  /// No description provided for @saving.
  ///
  /// In uz, this message translates to:
  /// **'Saqlanmoqda'**
  String get saving;

  /// No description provided for @saved.
  ///
  /// In uz, this message translates to:
  /// **'Saqlandi'**
  String get saved;

  /// No description provided for @deleted.
  ///
  /// In uz, this message translates to:
  /// **'O\'chirildi'**
  String get deleted;

  /// No description provided for @search.
  ///
  /// In uz, this message translates to:
  /// **'Qidirish'**
  String get search;

  /// No description provided for @nothingFound.
  ///
  /// In uz, this message translates to:
  /// **'Hech narsa topilmadi'**
  String get nothingFound;

  /// No description provided for @more.
  ///
  /// In uz, this message translates to:
  /// **'Yana'**
  String get more;

  /// No description provided for @all.
  ///
  /// In uz, this message translates to:
  /// **'Hammasi'**
  String get all;

  /// No description provided for @allBranches.
  ///
  /// In uz, this message translates to:
  /// **'Hammasi'**
  String get allBranches;

  /// No description provided for @branch.
  ///
  /// In uz, this message translates to:
  /// **'Filial'**
  String get branch;

  /// No description provided for @profile.
  ///
  /// In uz, this message translates to:
  /// **'Profil'**
  String get profile;

  /// No description provided for @logout.
  ///
  /// In uz, this message translates to:
  /// **'Chiqish'**
  String get logout;

  /// No description provided for @viewOnly.
  ///
  /// In uz, this message translates to:
  /// **'Faqat ko\'rish'**
  String get viewOnly;

  /// No description provided for @pickBranchToEdit.
  ///
  /// In uz, this message translates to:
  /// **'Qo\'shish va tahrirlash uchun tepadan filialni tanlang'**
  String get pickBranchToEdit;

  /// No description provided for @noInternet.
  ///
  /// In uz, this message translates to:
  /// **'Internet yo\'q'**
  String get noInternet;

  /// No description provided for @fieldRequired.
  ///
  /// In uz, this message translates to:
  /// **'To\'ldiring'**
  String get fieldRequired;

  /// No description provided for @mustBePositive.
  ///
  /// In uz, this message translates to:
  /// **'0 dan katta bo\'lishi kerak'**
  String get mustBePositive;

  /// No description provided for @confirmDeleteMessage.
  ///
  /// In uz, this message translates to:
  /// **'«{what}» o\'chirilsinmi? Bu amalni qaytarib bo\'lmaydi.'**
  String confirmDeleteMessage(String what);

  /// No description provided for @date.
  ///
  /// In uz, this message translates to:
  /// **'Sana'**
  String get date;

  /// No description provided for @note.
  ///
  /// In uz, this message translates to:
  /// **'Izoh'**
  String get note;

  /// No description provided for @name.
  ///
  /// In uz, this message translates to:
  /// **'Nomi'**
  String get name;

  /// No description provided for @color.
  ///
  /// In uz, this message translates to:
  /// **'Rangi'**
  String get color;

  /// No description provided for @phone.
  ///
  /// In uz, this message translates to:
  /// **'Telefon'**
  String get phone;

  /// No description provided for @fullName.
  ///
  /// In uz, this message translates to:
  /// **'F.I.Sh.'**
  String get fullName;

  /// No description provided for @currency.
  ///
  /// In uz, this message translates to:
  /// **'Valyuta'**
  String get currency;

  /// No description provided for @currencyUzs.
  ///
  /// In uz, this message translates to:
  /// **'so\'m'**
  String get currencyUzs;

  /// No description provided for @currencyUsd.
  ///
  /// In uz, this message translates to:
  /// **'\$'**
  String get currencyUsd;

  /// No description provided for @qty.
  ///
  /// In uz, this message translates to:
  /// **'Dona'**
  String get qty;

  /// No description provided for @pcsUnit.
  ///
  /// In uz, this message translates to:
  /// **'dona'**
  String get pcsUnit;

  /// No description provided for @total.
  ///
  /// In uz, this message translates to:
  /// **'Jami'**
  String get total;

  /// No description provided for @amount.
  ///
  /// In uz, this message translates to:
  /// **'Summa'**
  String get amount;

  /// No description provided for @period.
  ///
  /// In uz, this message translates to:
  /// **'Davr'**
  String get period;

  /// No description provided for @month.
  ///
  /// In uz, this message translates to:
  /// **'Oy'**
  String get month;

  /// No description provided for @monthNames.
  ///
  /// In uz, this message translates to:
  /// **'Yanvar,Fevral,Mart,Aprel,May,Iyun,Iyul,Avgust,Sentabr,Oktabr,Noyabr,Dekabr'**
  String get monthNames;

  /// No description provided for @positionLabel.
  ///
  /// In uz, this message translates to:
  /// **'Lavozim'**
  String get positionLabel;

  /// No description provided for @statusLabel.
  ///
  /// In uz, this message translates to:
  /// **'Holati'**
  String get statusLabel;

  /// No description provided for @rateLine.
  ///
  /// In uz, this message translates to:
  /// **'kurs {rate}'**
  String rateLine(String rate);

  /// No description provided for @approxUzs.
  ///
  /// In uz, this message translates to:
  /// **'≈ {amount} (kurs {rate})'**
  String approxUzs(String amount, String rate);

  /// No description provided for @rateLoading.
  ///
  /// In uz, this message translates to:
  /// **'Kurs olinmoqda…'**
  String get rateLoading;

  /// No description provided for @errorNoInternet.
  ///
  /// In uz, this message translates to:
  /// **'Internet yo\'q. Qayta urinib ko\'ring'**
  String get errorNoInternet;

  /// No description provided for @errorForbidden.
  ///
  /// In uz, this message translates to:
  /// **'Bu amalga ruxsatingiz yo\'q'**
  String get errorForbidden;

  /// No description provided for @errorRateLimited.
  ///
  /// In uz, this message translates to:
  /// **'15 daqiqadan keyin urinib ko\'ring'**
  String get errorRateLimited;

  /// No description provided for @errorServer.
  ///
  /// In uz, this message translates to:
  /// **'Serverda xato, keyinroq urinib ko\'ring'**
  String get errorServer;

  /// No description provided for @errorUnknown.
  ///
  /// In uz, this message translates to:
  /// **'Xatolik yuz berdi'**
  String get errorUnknown;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In uz, this message translates to:
  /// **'Login yoki parol noto\'g\'ri'**
  String get errorInvalidCredentials;

  /// No description provided for @imageTooLarge.
  ///
  /// In uz, this message translates to:
  /// **'Rasm hajmi 5 MB dan oshmasligi kerak'**
  String get imageTooLarge;

  /// No description provided for @roleBoss.
  ///
  /// In uz, this message translates to:
  /// **'Boshliq'**
  String get roleBoss;

  /// No description provided for @roleHeadManager.
  ///
  /// In uz, this message translates to:
  /// **'Bosh manager'**
  String get roleHeadManager;

  /// No description provided for @roleAssistantManager.
  ///
  /// In uz, this message translates to:
  /// **'Yordamchi manager'**
  String get roleAssistantManager;

  /// No description provided for @roleStorekeeper.
  ///
  /// In uz, this message translates to:
  /// **'Omborchi'**
  String get roleStorekeeper;

  /// No description provided for @roleSeller.
  ///
  /// In uz, this message translates to:
  /// **'Sotuvchi'**
  String get roleSeller;

  /// No description provided for @stageBichuv.
  ///
  /// In uz, this message translates to:
  /// **'Bichuv'**
  String get stageBichuv;

  /// No description provided for @stageOverlok.
  ///
  /// In uz, this message translates to:
  /// **'Overlok'**
  String get stageOverlok;

  /// No description provided for @stageTikuv.
  ///
  /// In uz, this message translates to:
  /// **'Tikuv'**
  String get stageTikuv;

  /// No description provided for @stageRaspa.
  ///
  /// In uz, this message translates to:
  /// **'Raspa'**
  String get stageRaspa;

  /// No description provided for @stageChistka.
  ///
  /// In uz, this message translates to:
  /// **'Chistka'**
  String get stageChistka;

  /// No description provided for @stagePiston.
  ///
  /// In uz, this message translates to:
  /// **'Piston'**
  String get stagePiston;

  /// No description provided for @stageDazmol.
  ///
  /// In uz, this message translates to:
  /// **'Dazmol'**
  String get stageDazmol;

  /// No description provided for @stageUpakovka.
  ///
  /// In uz, this message translates to:
  /// **'Upakovka'**
  String get stageUpakovka;

  /// No description provided for @posBichuvchi.
  ///
  /// In uz, this message translates to:
  /// **'Bichuvchi'**
  String get posBichuvchi;

  /// No description provided for @posOverlokchi.
  ///
  /// In uz, this message translates to:
  /// **'Overlokchi'**
  String get posOverlokchi;

  /// No description provided for @posTikuvchi.
  ///
  /// In uz, this message translates to:
  /// **'Tikuvchi'**
  String get posTikuvchi;

  /// No description provided for @posRaspachi.
  ///
  /// In uz, this message translates to:
  /// **'Raspachi'**
  String get posRaspachi;

  /// No description provided for @posChistkachi.
  ///
  /// In uz, this message translates to:
  /// **'Chistkachi'**
  String get posChistkachi;

  /// No description provided for @posPistonchi.
  ///
  /// In uz, this message translates to:
  /// **'Pistonchi'**
  String get posPistonchi;

  /// No description provided for @posDazmolchi.
  ///
  /// In uz, this message translates to:
  /// **'Dazmolchi'**
  String get posDazmolchi;

  /// No description provided for @posUpakovkachi.
  ///
  /// In uz, this message translates to:
  /// **'Upakovkachi'**
  String get posUpakovkachi;

  /// No description provided for @navHome.
  ///
  /// In uz, this message translates to:
  /// **'Bosh sahifa'**
  String get navHome;

  /// No description provided for @navStats.
  ///
  /// In uz, this message translates to:
  /// **'Statistika'**
  String get navStats;

  /// No description provided for @navProduction.
  ///
  /// In uz, this message translates to:
  /// **'Ishlab chiqarish'**
  String get navProduction;

  /// No description provided for @navWarehouse.
  ///
  /// In uz, this message translates to:
  /// **'Ombor'**
  String get navWarehouse;

  /// No description provided for @navMaterials.
  ///
  /// In uz, this message translates to:
  /// **'Xomashyo'**
  String get navMaterials;

  /// No description provided for @navExpenses.
  ///
  /// In uz, this message translates to:
  /// **'Xarajatlar'**
  String get navExpenses;

  /// No description provided for @navFinished.
  ///
  /// In uz, this message translates to:
  /// **'Tayyor mahsulot'**
  String get navFinished;

  /// No description provided for @navWorkers.
  ///
  /// In uz, this message translates to:
  /// **'Hodimlar'**
  String get navWorkers;

  /// No description provided for @navModels.
  ///
  /// In uz, this message translates to:
  /// **'Modellar'**
  String get navModels;

  /// No description provided for @navPayroll.
  ///
  /// In uz, this message translates to:
  /// **'Oylik'**
  String get navPayroll;

  /// No description provided for @navSales.
  ///
  /// In uz, this message translates to:
  /// **'Sotuv'**
  String get navSales;

  /// No description provided for @navSellerStock.
  ///
  /// In uz, this message translates to:
  /// **'Zaxiram va narxlar'**
  String get navSellerStock;

  /// No description provided for @navCustomers.
  ///
  /// In uz, this message translates to:
  /// **'Mijozlar'**
  String get navCustomers;

  /// No description provided for @navUsers.
  ///
  /// In uz, this message translates to:
  /// **'Foydalanuvchilar'**
  String get navUsers;

  /// No description provided for @navActivity.
  ///
  /// In uz, this message translates to:
  /// **'Faoliyat lentasi'**
  String get navActivity;

  /// No description provided for @navAssistantsActivity.
  ///
  /// In uz, this message translates to:
  /// **'Yordamchilar faoliyati'**
  String get navAssistantsActivity;

  /// No description provided for @packedOf.
  ///
  /// In uz, this message translates to:
  /// **'Tayyor: {done} / {total} dona'**
  String packedOf(String done, String total);

  /// No description provided for @allPacked.
  ///
  /// In uz, this message translates to:
  /// **'Hammasi qadoqlandi'**
  String get allPacked;

  /// No description provided for @notCutYet.
  ///
  /// In uz, this message translates to:
  /// **'Hali bichilmagan'**
  String get notCutYet;

  /// No description provided for @nothingWaiting.
  ///
  /// In uz, this message translates to:
  /// **'Kutayotgan ish yo\'q'**
  String get nothingWaiting;

  /// No description provided for @quickActions.
  ///
  /// In uz, this message translates to:
  /// **'Tezkor amallar'**
  String get quickActions;

  /// No description provided for @tabProduction.
  ///
  /// In uz, this message translates to:
  /// **'Partiyalar'**
  String get tabProduction;

  /// No description provided for @tabFinished.
  ///
  /// In uz, this message translates to:
  /// **'Tayyor'**
  String get tabFinished;

  /// No description provided for @tabSellerStock.
  ///
  /// In uz, this message translates to:
  /// **'Zaxira'**
  String get tabSellerStock;

  /// No description provided for @loginSubtitle.
  ///
  /// In uz, this message translates to:
  /// **'Tikuv sexi boshqaruvi'**
  String get loginSubtitle;

  /// No description provided for @loginWelcome.
  ///
  /// In uz, this message translates to:
  /// **'Xush kelibsiz'**
  String get loginWelcome;

  /// No description provided for @loginPrompt.
  ///
  /// In uz, this message translates to:
  /// **'Telefon raqamingiz va parolingizni kiriting'**
  String get loginPrompt;

  /// No description provided for @loginHelp.
  ///
  /// In uz, this message translates to:
  /// **'Parolni unutgan bo\'lsangiz, boshliqqa murojaat qiling — u yangi parol beradi.'**
  String get loginHelp;

  /// No description provided for @password.
  ///
  /// In uz, this message translates to:
  /// **'Parol'**
  String get password;

  /// No description provided for @showPassword.
  ///
  /// In uz, this message translates to:
  /// **'Parolni ko\'rsatish'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In uz, this message translates to:
  /// **'Parolni yashirish'**
  String get hidePassword;

  /// No description provided for @signIn.
  ///
  /// In uz, this message translates to:
  /// **'Kirish'**
  String get signIn;

  /// No description provided for @pageNotFound.
  ///
  /// In uz, this message translates to:
  /// **'Sahifa topilmadi'**
  String get pageNotFound;

  /// No description provided for @goHome.
  ///
  /// In uz, this message translates to:
  /// **'Bosh sahifaga'**
  String get goHome;

  /// No description provided for @newBatch.
  ///
  /// In uz, this message translates to:
  /// **'Yangi partiya'**
  String get newBatch;

  /// No description provided for @batch.
  ///
  /// In uz, this message translates to:
  /// **'Partiya'**
  String get batch;

  /// No description provided for @batchCode.
  ///
  /// In uz, this message translates to:
  /// **'Kod'**
  String get batchCode;

  /// No description provided for @model.
  ///
  /// In uz, this message translates to:
  /// **'Model'**
  String get model;

  /// No description provided for @cutQty.
  ///
  /// In uz, this message translates to:
  /// **'Bichilgan'**
  String get cutQty;

  /// No description provided for @cutQtyShort.
  ///
  /// In uz, this message translates to:
  /// **'bichilgan'**
  String get cutQtyShort;

  /// No description provided for @stagesWaiting.
  ///
  /// In uz, this message translates to:
  /// **'Bosqichlarda kutayotgan'**
  String get stagesWaiting;

  /// No description provided for @statusOpen.
  ///
  /// In uz, this message translates to:
  /// **'Ochiq'**
  String get statusOpen;

  /// No description provided for @statusClosed.
  ///
  /// In uz, this message translates to:
  /// **'Yakunlangan'**
  String get statusClosed;

  /// No description provided for @emptyBatches.
  ///
  /// In uz, this message translates to:
  /// **'Hali partiya yo\'q'**
  String get emptyBatches;

  /// No description provided for @modelNotChosen.
  ///
  /// In uz, this message translates to:
  /// **'Model tanlanmagan'**
  String get modelNotChosen;

  /// No description provided for @openBatches.
  ///
  /// In uz, this message translates to:
  /// **'Ochiq partiyalar'**
  String get openBatches;

  /// No description provided for @waitingInStages.
  ///
  /// In uz, this message translates to:
  /// **'Bosqichlarda kutayotgan'**
  String get waitingInStages;

  /// No description provided for @todayDone.
  ///
  /// In uz, this message translates to:
  /// **'Bugun bajarilgan ish'**
  String get todayDone;

  /// No description provided for @noLotsWithStock.
  ///
  /// In uz, this message translates to:
  /// **'Qoldig\'i bor xomashyo yo\'q. Avval xomashyo qo\'shing'**
  String get noLotsWithStock;

  /// No description provided for @addLot.
  ///
  /// In uz, this message translates to:
  /// **'Yana lot'**
  String get addLot;

  /// No description provided for @materialLot.
  ///
  /// In uz, this message translates to:
  /// **'Xomashyo loti'**
  String get materialLot;

  /// No description provided for @remainingLabel.
  ///
  /// In uz, this message translates to:
  /// **'Qoldiq: {value}'**
  String remainingLabel(String value);

  /// No description provided for @removeRow.
  ///
  /// In uz, this message translates to:
  /// **'Qatorni olib tashlash'**
  String get removeRow;

  /// No description provided for @kg.
  ///
  /// In uz, this message translates to:
  /// **'Kg'**
  String get kg;

  /// No description provided for @stockedMessage.
  ///
  /// In uz, this message translates to:
  /// **'Omborga tushdi: {qty} dona'**
  String stockedMessage(String qty);

  /// No description provided for @noWorkersForPosition.
  ///
  /// In uz, this message translates to:
  /// **'{position} lavozimida faol hodim yo\'q. Avval hodim qo\'shing'**
  String noWorkersForPosition(String position);

  /// No description provided for @waitingLabel.
  ///
  /// In uz, this message translates to:
  /// **'Kutayotgan: {qty} dona'**
  String waitingLabel(String qty);

  /// No description provided for @emptyModels.
  ///
  /// In uz, this message translates to:
  /// **'Hali model yo\'q'**
  String get emptyModels;

  /// No description provided for @addWorkerRow.
  ///
  /// In uz, this message translates to:
  /// **'Yana hodim'**
  String get addWorkerRow;

  /// No description provided for @worker.
  ///
  /// In uz, this message translates to:
  /// **'Hodim'**
  String get worker;

  /// No description provided for @lineAmount.
  ///
  /// In uz, this message translates to:
  /// **'{qty} × {rate} = {sum}'**
  String lineAmount(String qty, String rate, String sum);

  /// No description provided for @maxLabel.
  ///
  /// In uz, this message translates to:
  /// **'Ko\'pi bilan: {value}'**
  String maxLabel(String value);

  /// No description provided for @done.
  ///
  /// In uz, this message translates to:
  /// **'Bajarildi'**
  String get done;

  /// No description provided for @defect.
  ///
  /// In uz, this message translates to:
  /// **'Brak'**
  String get defect;

  /// No description provided for @doneCount.
  ///
  /// In uz, this message translates to:
  /// **'Bajarilgan'**
  String get doneCount;

  /// No description provided for @waiting.
  ///
  /// In uz, this message translates to:
  /// **'Kutayotgan'**
  String get waiting;

  /// No description provided for @stages.
  ///
  /// In uz, this message translates to:
  /// **'Bosqichlar'**
  String get stages;

  /// No description provided for @history.
  ///
  /// In uz, this message translates to:
  /// **'Yozuvlar tarixi'**
  String get history;

  /// No description provided for @stageSkipped.
  ///
  /// In uz, this message translates to:
  /// **'o\'tkazib yuboriladi'**
  String get stageSkipped;

  /// No description provided for @editRecord.
  ///
  /// In uz, this message translates to:
  /// **'Yozuvni tahrirlash'**
  String get editRecord;

  /// No description provided for @noRecordsYet.
  ///
  /// In uz, this message translates to:
  /// **'Hali yozuv yo\'q'**
  String get noRecordsYet;

  /// No description provided for @newModel.
  ///
  /// In uz, this message translates to:
  /// **'Yangi model'**
  String get newModel;

  /// No description provided for @extraServiceOptional.
  ///
  /// In uz, this message translates to:
  /// **'Qo\'shimcha xizmat (ixtiyoriy)'**
  String get extraServiceOptional;

  /// No description provided for @totalRatePerPiece.
  ///
  /// In uz, this message translates to:
  /// **'Bir dona uchun jami ish haqi'**
  String get totalRatePerPiece;

  /// No description provided for @camera.
  ///
  /// In uz, this message translates to:
  /// **'Kamera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In uz, this message translates to:
  /// **'Galereya'**
  String get gallery;

  /// No description provided for @chooseFile.
  ///
  /// In uz, this message translates to:
  /// **'Fayl tanlash'**
  String get chooseFile;

  /// No description provided for @parts.
  ///
  /// In uz, this message translates to:
  /// **'Qismlar'**
  String get parts;

  /// No description provided for @removePart.
  ///
  /// In uz, this message translates to:
  /// **'«{part}» qismini olib tashlash'**
  String removePart(String part);

  /// No description provided for @partName.
  ///
  /// In uz, this message translates to:
  /// **'Qism nomi'**
  String get partName;

  /// No description provided for @addPart.
  ///
  /// In uz, this message translates to:
  /// **'Qism'**
  String get addPart;

  /// No description provided for @stagePrices.
  ///
  /// In uz, this message translates to:
  /// **'Bosqichlar va narxlar'**
  String get stagePrices;

  /// No description provided for @priceUzs.
  ///
  /// In uz, this message translates to:
  /// **'Narx (so\'m)'**
  String get priceUzs;

  /// No description provided for @dtfOptional.
  ///
  /// In uz, this message translates to:
  /// **'DTF narxi (ixtiyoriy)'**
  String get dtfOptional;

  /// No description provided for @makeInactive.
  ///
  /// In uz, this message translates to:
  /// **'Nofaol qilish'**
  String get makeInactive;

  /// No description provided for @makeActive.
  ///
  /// In uz, this message translates to:
  /// **'Faol qilish'**
  String get makeActive;

  /// No description provided for @inactive.
  ///
  /// In uz, this message translates to:
  /// **'Nofaol'**
  String get inactive;

  /// No description provided for @perPieceRate.
  ///
  /// In uz, this message translates to:
  /// **'1 dona: {value}'**
  String perPieceRate(String value);

  /// No description provided for @newWorker.
  ///
  /// In uz, this message translates to:
  /// **'Yangi hodim'**
  String get newWorker;

  /// No description provided for @dismiss.
  ///
  /// In uz, this message translates to:
  /// **'Ishdan bo\'shatish'**
  String get dismiss;

  /// No description provided for @confirmDismiss.
  ///
  /// In uz, this message translates to:
  /// **'{name} ishdan bo\'shatilsinmi? U ro\'yxatda \"Bo\'shagan\" bo\'lib qoladi.'**
  String confirmDismiss(String name);

  /// No description provided for @hiredAt.
  ///
  /// In uz, this message translates to:
  /// **'Ishga kirgan sana'**
  String get hiredAt;

  /// No description provided for @statusActive.
  ///
  /// In uz, this message translates to:
  /// **'Faol'**
  String get statusActive;

  /// No description provided for @statusDismissed.
  ///
  /// In uz, this message translates to:
  /// **'Bo\'shagan'**
  String get statusDismissed;

  /// No description provided for @emptyWorkers.
  ///
  /// In uz, this message translates to:
  /// **'Hali hodim yo\'q'**
  String get emptyWorkers;

  /// No description provided for @thisMonth.
  ///
  /// In uz, this message translates to:
  /// **'Shu oy: {month}'**
  String thisMonth(String month);

  /// No description provided for @earned.
  ///
  /// In uz, this message translates to:
  /// **'Ish haqi'**
  String get earned;

  /// No description provided for @advance.
  ///
  /// In uz, this message translates to:
  /// **'Avans'**
  String get advance;

  /// No description provided for @balance.
  ///
  /// In uz, this message translates to:
  /// **'Qoldiq'**
  String get balance;

  /// No description provided for @newMaterial.
  ///
  /// In uz, this message translates to:
  /// **'Xomashyo qo\'shish'**
  String get newMaterial;

  /// No description provided for @remainingTotal.
  ///
  /// In uz, this message translates to:
  /// **'Qoldiq / jami'**
  String get remainingTotal;

  /// No description provided for @pricePerKg.
  ///
  /// In uz, this message translates to:
  /// **'1 kg narxi'**
  String get pricePerKg;

  /// No description provided for @clear.
  ///
  /// In uz, this message translates to:
  /// **'Tozalash'**
  String get clear;

  /// No description provided for @withStock.
  ///
  /// In uz, this message translates to:
  /// **'Qoldig\'i bor'**
  String get withStock;

  /// No description provided for @dateRange.
  ///
  /// In uz, this message translates to:
  /// **'Sana oralig\'i'**
  String get dateRange;

  /// No description provided for @emptyMaterials.
  ///
  /// In uz, this message translates to:
  /// **'Hali xomashyo yo\'q'**
  String get emptyMaterials;

  /// No description provided for @volumeKg.
  ///
  /// In uz, this message translates to:
  /// **'Hajmi (kg)'**
  String get volumeKg;

  /// No description provided for @newExpense.
  ///
  /// In uz, this message translates to:
  /// **'Xarajat qo\'shish'**
  String get newExpense;

  /// No description provided for @emptyExpenses.
  ///
  /// In uz, this message translates to:
  /// **'Hali xarajat yo\'q'**
  String get emptyExpenses;

  /// No description provided for @emptyFinished.
  ///
  /// In uz, this message translates to:
  /// **'Tayyor mahsulot yo\'q'**
  String get emptyFinished;

  /// No description provided for @finishedTotal.
  ///
  /// In uz, this message translates to:
  /// **'Jami qoldiq'**
  String get finishedTotal;

  /// No description provided for @movements.
  ///
  /// In uz, this message translates to:
  /// **'Harakatlar'**
  String get movements;

  /// No description provided for @noMovements.
  ///
  /// In uz, this message translates to:
  /// **'Harakat yo\'q'**
  String get noMovements;

  /// No description provided for @addModelRow.
  ///
  /// In uz, this message translates to:
  /// **'Yana model'**
  String get addModelRow;

  /// No description provided for @greeting.
  ///
  /// In uz, this message translates to:
  /// **'Salom, {name}!'**
  String greeting(String name);

  /// No description provided for @materialRemaining.
  ///
  /// In uz, this message translates to:
  /// **'Xomashyo qoldig\'i'**
  String get materialRemaining;

  /// No description provided for @finishedRemaining.
  ///
  /// In uz, this message translates to:
  /// **'Tayyor mahsulot qoldig\'i'**
  String get finishedRemaining;

  /// No description provided for @sell.
  ///
  /// In uz, this message translates to:
  /// **'Sotish'**
  String get sell;

  /// No description provided for @newSale.
  ///
  /// In uz, this message translates to:
  /// **'Yangi sotuv'**
  String get newSale;

  /// No description provided for @emptySales.
  ///
  /// In uz, this message translates to:
  /// **'Hali sotuv yo\'q'**
  String get emptySales;

  /// No description provided for @cancelSale.
  ///
  /// In uz, this message translates to:
  /// **'Sotuvni bekor qilish'**
  String get cancelSale;

  /// No description provided for @confirmCancelSale.
  ///
  /// In uz, this message translates to:
  /// **'Sotuv bekor qilinsinmi? {qty} zaxiraga qaytadi.'**
  String confirmCancelSale(String qty);

  /// No description provided for @saleCancelled.
  ///
  /// In uz, this message translates to:
  /// **'Sotuv bekor qilindi, mahsulot zaxiraga qaytdi'**
  String get saleCancelled;

  /// No description provided for @cancelled.
  ///
  /// In uz, this message translates to:
  /// **'Bekor qilingan'**
  String get cancelled;

  /// No description provided for @myStock.
  ///
  /// In uz, this message translates to:
  /// **'Zaxiram'**
  String get myStock;

  /// No description provided for @todaySales.
  ///
  /// In uz, this message translates to:
  /// **'Bugungi sotuv'**
  String get todaySales;

  /// No description provided for @soldMessage.
  ///
  /// In uz, this message translates to:
  /// **'Sotildi'**
  String get soldMessage;

  /// No description provided for @stepCustomer.
  ///
  /// In uz, this message translates to:
  /// **'Mijoz'**
  String get stepCustomer;

  /// No description provided for @stepProducts.
  ///
  /// In uz, this message translates to:
  /// **'Mahsulotlar'**
  String get stepProducts;

  /// No description provided for @stepTotal.
  ///
  /// In uz, this message translates to:
  /// **'Jami'**
  String get stepTotal;

  /// No description provided for @back.
  ///
  /// In uz, this message translates to:
  /// **'Orqaga'**
  String get back;

  /// No description provided for @next.
  ///
  /// In uz, this message translates to:
  /// **'Keyingi'**
  String get next;

  /// No description provided for @searchCustomer.
  ///
  /// In uz, this message translates to:
  /// **'Mijozni qidirish'**
  String get searchCustomer;

  /// No description provided for @newCustomer.
  ///
  /// In uz, this message translates to:
  /// **'Yangi mijoz'**
  String get newCustomer;

  /// No description provided for @emptyCustomers.
  ///
  /// In uz, this message translates to:
  /// **'Hali mijoz yo\'q'**
  String get emptyCustomers;

  /// No description provided for @emptyStock.
  ///
  /// In uz, this message translates to:
  /// **'Zaxirangizda mahsulot yo\'q'**
  String get emptyStock;

  /// No description provided for @priceNotSet.
  ///
  /// In uz, this message translates to:
  /// **'Narx qo\'yilmagan'**
  String get priceNotSet;

  /// No description provided for @count.
  ///
  /// In uz, this message translates to:
  /// **'Soni'**
  String get count;

  /// No description provided for @stockLabel.
  ///
  /// In uz, this message translates to:
  /// **'Zaxira: {value}'**
  String stockLabel(String value);

  /// No description provided for @price.
  ///
  /// In uz, this message translates to:
  /// **'Narx'**
  String get price;

  /// No description provided for @customerName.
  ///
  /// In uz, this message translates to:
  /// **'Ism'**
  String get customerName;

  /// No description provided for @giveAdvance.
  ///
  /// In uz, this message translates to:
  /// **'Avans berish'**
  String get giveAdvance;

  /// No description provided for @paySalary.
  ///
  /// In uz, this message translates to:
  /// **'Oylik berish'**
  String get paySalary;

  /// No description provided for @carryOver.
  ///
  /// In uz, this message translates to:
  /// **'O\'tgan oydan'**
  String get carryOver;

  /// No description provided for @worked.
  ///
  /// In uz, this message translates to:
  /// **'Ishladi'**
  String get worked;

  /// No description provided for @paid.
  ///
  /// In uz, this message translates to:
  /// **'Berildi'**
  String get paid;

  /// No description provided for @emptyPayroll.
  ///
  /// In uz, this message translates to:
  /// **'Bu oyda hodim yo\'q'**
  String get emptyPayroll;

  /// No description provided for @prevMonth.
  ///
  /// In uz, this message translates to:
  /// **'Oldingi oy'**
  String get prevMonth;

  /// No description provided for @nextMonth.
  ///
  /// In uz, this message translates to:
  /// **'Keyingi oy'**
  String get nextMonth;

  /// No description provided for @workDone.
  ///
  /// In uz, this message translates to:
  /// **'Bajarilgan ishlar'**
  String get workDone;

  /// No description provided for @payments.
  ///
  /// In uz, this message translates to:
  /// **'To\'lovlar'**
  String get payments;

  /// No description provided for @noPayments.
  ///
  /// In uz, this message translates to:
  /// **'To\'lov yo\'q'**
  String get noPayments;

  /// No description provided for @salary.
  ///
  /// In uz, this message translates to:
  /// **'Oylik'**
  String get salary;

  /// No description provided for @amountUzs.
  ///
  /// In uz, this message translates to:
  /// **'Summa (so\'m)'**
  String get amountUzs;

  /// No description provided for @newUser.
  ///
  /// In uz, this message translates to:
  /// **'Yangi foydalanuvchi'**
  String get newUser;

  /// No description provided for @block.
  ///
  /// In uz, this message translates to:
  /// **'Bloklash'**
  String get block;

  /// No description provided for @unblock.
  ///
  /// In uz, this message translates to:
  /// **'Blokdan chiqarish'**
  String get unblock;

  /// No description provided for @blocked.
  ///
  /// In uz, this message translates to:
  /// **'Bloklangan'**
  String get blocked;

  /// No description provided for @resetPassword.
  ///
  /// In uz, this message translates to:
  /// **'Parolni tiklash'**
  String get resetPassword;

  /// No description provided for @roleLabel.
  ///
  /// In uz, this message translates to:
  /// **'Rol'**
  String get roleLabel;

  /// No description provided for @emptyUsers.
  ///
  /// In uz, this message translates to:
  /// **'Foydalanuvchi yo\'q'**
  String get emptyUsers;

  /// No description provided for @newPassword.
  ///
  /// In uz, this message translates to:
  /// **'Yangi parol'**
  String get newPassword;

  /// No description provided for @passwordMin8.
  ///
  /// In uz, this message translates to:
  /// **'Kamida 8 belgi'**
  String get passwordMin8;

  /// No description provided for @user.
  ///
  /// In uz, this message translates to:
  /// **'Foydalanuvchi'**
  String get user;

  /// No description provided for @allUsers.
  ///
  /// In uz, this message translates to:
  /// **'Hamma foydalanuvchilar'**
  String get allUsers;

  /// No description provided for @field.
  ///
  /// In uz, this message translates to:
  /// **'Maydon'**
  String get field;

  /// No description provided for @before.
  ///
  /// In uz, this message translates to:
  /// **'Oldin'**
  String get before;

  /// No description provided for @after.
  ///
  /// In uz, this message translates to:
  /// **'Keyin'**
  String get after;

  /// No description provided for @emptyActivity.
  ///
  /// In uz, this message translates to:
  /// **'Hali faoliyat yo\'q'**
  String get emptyActivity;

  /// No description provided for @edited.
  ///
  /// In uz, this message translates to:
  /// **'Tahrirlangan'**
  String get edited;

  /// No description provided for @statsOverview.
  ///
  /// In uz, this message translates to:
  /// **'Umumiy'**
  String get statsOverview;

  /// No description provided for @statsWorkers.
  ///
  /// In uz, this message translates to:
  /// **'Faol hodimlar'**
  String get statsWorkers;

  /// No description provided for @statsFinance.
  ///
  /// In uz, this message translates to:
  /// **'Moliya'**
  String get statsFinance;

  /// No description provided for @periodToday.
  ///
  /// In uz, this message translates to:
  /// **'Bugun'**
  String get periodToday;

  /// No description provided for @periodWeek.
  ///
  /// In uz, this message translates to:
  /// **'Hafta'**
  String get periodWeek;

  /// No description provided for @periodMonth.
  ///
  /// In uz, this message translates to:
  /// **'Oy'**
  String get periodMonth;

  /// No description provided for @periodRange.
  ///
  /// In uz, this message translates to:
  /// **'Oraliq'**
  String get periodRange;

  /// No description provided for @statProduced.
  ///
  /// In uz, this message translates to:
  /// **'Ishlab chiqarildi'**
  String get statProduced;

  /// No description provided for @statSold.
  ///
  /// In uz, this message translates to:
  /// **'Sotildi'**
  String get statSold;

  /// No description provided for @statMaterialPurchase.
  ///
  /// In uz, this message translates to:
  /// **'Xomashyo xaridi'**
  String get statMaterialPurchase;

  /// No description provided for @statPayroll.
  ///
  /// In uz, this message translates to:
  /// **'Ish haqi'**
  String get statPayroll;

  /// No description provided for @statProfit.
  ///
  /// In uz, this message translates to:
  /// **'Sodda foyda'**
  String get statProfit;

  /// No description provided for @profitNote.
  ///
  /// In uz, this message translates to:
  /// **'taxminiy, kassa usulida'**
  String get profitNote;

  /// No description provided for @dailyProduction.
  ///
  /// In uz, this message translates to:
  /// **'Kunlik ishlab chiqarish'**
  String get dailyProduction;

  /// No description provided for @byModel.
  ///
  /// In uz, this message translates to:
  /// **'Model bo\'yicha'**
  String get byModel;

  /// No description provided for @defectsByStage.
  ///
  /// In uz, this message translates to:
  /// **'Brak (bosqich bo\'yicha)'**
  String get defectsByStage;

  /// No description provided for @activeWorkers.
  ///
  /// In uz, this message translates to:
  /// **'faol hodim'**
  String get activeWorkers;

  /// No description provided for @byPosition.
  ///
  /// In uz, this message translates to:
  /// **'Lavozim bo\'yicha'**
  String get byPosition;

  /// No description provided for @ranking.
  ///
  /// In uz, this message translates to:
  /// **'Reyting (ish haqi bo\'yicha)'**
  String get ranking;

  /// No description provided for @idleWorkers.
  ///
  /// In uz, this message translates to:
  /// **'Davr ichida ishi bo\'lmagan faol hodimlar'**
  String get idleWorkers;

  /// No description provided for @noIdleWorkers.
  ///
  /// In uz, this message translates to:
  /// **'Hamma hodimlarda ish bor'**
  String get noIdleWorkers;

  /// No description provided for @finishedByBranch.
  ///
  /// In uz, this message translates to:
  /// **'Tayyor mahsulot (filial × model)'**
  String get finishedByBranch;

  /// No description provided for @dailySales.
  ///
  /// In uz, this message translates to:
  /// **'Kunlik sotuv'**
  String get dailySales;

  /// No description provided for @byCustomer.
  ///
  /// In uz, this message translates to:
  /// **'Mijoz bo\'yicha'**
  String get byCustomer;

  /// No description provided for @revenue.
  ///
  /// In uz, this message translates to:
  /// **'Tushum'**
  String get revenue;

  /// No description provided for @byMonths.
  ///
  /// In uz, this message translates to:
  /// **'Oylar kesimida'**
  String get byMonths;

  /// No description provided for @expensesByName.
  ///
  /// In uz, this message translates to:
  /// **'Xarajatlar (nomi bo\'yicha)'**
  String get expensesByName;

  /// No description provided for @noDataForPeriod.
  ///
  /// In uz, this message translates to:
  /// **'Bu davrda ma\'lumot yo\'q'**
  String get noDataForPeriod;

  /// No description provided for @day.
  ///
  /// In uz, this message translates to:
  /// **'kun'**
  String get day;

  /// No description provided for @modelDeactivatedInstead.
  ///
  /// In uz, this message translates to:
  /// **'Model partiyada ishlatilgan — o\'chirilmadi, nofaol qilindi'**
  String get modelDeactivatedInstead;

  /// No description provided for @defectReason.
  ///
  /// In uz, this message translates to:
  /// **'Izoh (sababi)'**
  String get defectReason;

  /// No description provided for @negativeBalanceWarning.
  ///
  /// In uz, this message translates to:
  /// **'Saqlandi. Diqqat: hodim qoldig\'i manfiy — {balance}'**
  String negativeBalanceWarning(String balance);

  /// No description provided for @phoneLogin.
  ///
  /// In uz, this message translates to:
  /// **'Telefon raqami (login)'**
  String get phoneLogin;

  /// No description provided for @phoneNumber.
  ///
  /// In uz, this message translates to:
  /// **'Telefon raqami'**
  String get phoneNumber;

  /// No description provided for @phoneHint.
  ///
  /// In uz, this message translates to:
  /// **'Masalan: 90 000 00 00'**
  String get phoneHint;

  /// No description provided for @changePassword.
  ///
  /// In uz, this message translates to:
  /// **'Parolni o\'zgartirish'**
  String get changePassword;

  /// No description provided for @oldPassword.
  ///
  /// In uz, this message translates to:
  /// **'Eski parol'**
  String get oldPassword;

  /// No description provided for @repeatPassword.
  ///
  /// In uz, this message translates to:
  /// **'Yangi parolni takrorlang'**
  String get repeatPassword;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In uz, this message translates to:
  /// **'Parollar mos emas'**
  String get passwordsDontMatch;

  /// No description provided for @passwordChanged.
  ///
  /// In uz, this message translates to:
  /// **'Parol o\'zgartirildi. Boshqa qurilmalarda qayta kirish kerak'**
  String get passwordChanged;

  /// No description provided for @moveProduction.
  ///
  /// In uz, this message translates to:
  /// **'Upakovkadan kirim'**
  String get moveProduction;

  /// No description provided for @moveSale.
  ///
  /// In uz, this message translates to:
  /// **'Sotuv'**
  String get moveSale;

  /// No description provided for @moveSaleCancel.
  ///
  /// In uz, this message translates to:
  /// **'Sotuv bekor qilindi (qaytdi)'**
  String get moveSaleCancel;

  /// No description provided for @statsNetProfit.
  ///
  /// In uz, this message translates to:
  /// **'Sof foyda'**
  String get statsNetProfit;

  /// No description provided for @statsBatchCosts.
  ///
  /// In uz, this message translates to:
  /// **'Tannarx'**
  String get statsBatchCosts;

  /// No description provided for @netProfitNote.
  ///
  /// In uz, this message translates to:
  /// **'tushum − sotilgan mahsulot tannarxi'**
  String get netProfitNote;

  /// No description provided for @statCostOfGoods.
  ///
  /// In uz, this message translates to:
  /// **'Sotilgan mahsulot tannarxi'**
  String get statCostOfGoods;

  /// No description provided for @costLabel.
  ///
  /// In uz, this message translates to:
  /// **'Tannarx'**
  String get costLabel;

  /// No description provided for @profitLabel.
  ///
  /// In uz, this message translates to:
  /// **'Foyda'**
  String get profitLabel;

  /// No description provided for @margin.
  ///
  /// In uz, this message translates to:
  /// **'Marja'**
  String get margin;

  /// No description provided for @byBranch.
  ///
  /// In uz, this message translates to:
  /// **'Filial bo\'yicha'**
  String get byBranch;

  /// No description provided for @dailyProfit.
  ///
  /// In uz, this message translates to:
  /// **'Kunlik sof foyda'**
  String get dailyProfit;

  /// No description provided for @unitCost.
  ///
  /// In uz, this message translates to:
  /// **'1 dona tannarxi'**
  String get unitCost;

  /// No description provided for @materialUnit.
  ///
  /// In uz, this message translates to:
  /// **'Mato ulushi'**
  String get materialUnit;

  /// No description provided for @wagesUnit.
  ///
  /// In uz, this message translates to:
  /// **'Bo\'limlar haqi'**
  String get wagesUnit;

  /// No description provided for @productionUnit.
  ///
  /// In uz, this message translates to:
  /// **'Ishlab chiqarish'**
  String get productionUnit;

  /// No description provided for @overheadUnit.
  ///
  /// In uz, this message translates to:
  /// **'Qo\'shimcha xarajat'**
  String get overheadUnit;

  /// No description provided for @perUnitNote.
  ///
  /// In uz, this message translates to:
  /// **'1 dona uchun'**
  String get perUnitNote;

  /// No description provided for @materialTotal.
  ///
  /// In uz, this message translates to:
  /// **'Partiyaga ketgan mato'**
  String get materialTotal;

  /// No description provided for @wagesByStage.
  ///
  /// In uz, this message translates to:
  /// **'Bo\'limlar haqi (bosqich bo\'yicha)'**
  String get wagesByStage;

  /// No description provided for @producedShort.
  ///
  /// In uz, this message translates to:
  /// **'Ishlab chiqarildi'**
  String get producedShort;

  /// No description provided for @soldShort.
  ///
  /// In uz, this message translates to:
  /// **'Sotildi'**
  String get soldShort;

  /// No description provided for @inStockShort.
  ///
  /// In uz, this message translates to:
  /// **'Omborda'**
  String get inStockShort;

  /// No description provided for @onlyInStock.
  ///
  /// In uz, this message translates to:
  /// **'Faqat omborda borlari'**
  String get onlyInStock;

  /// No description provided for @noBatchCosts.
  ///
  /// In uz, this message translates to:
  /// **'Tannarxi hisoblangan partiya yo\'q'**
  String get noBatchCosts;

  /// No description provided for @setOverhead.
  ///
  /// In uz, this message translates to:
  /// **'Qo\'shimcha xarajat'**
  String get setOverhead;

  /// No description provided for @overheadField.
  ///
  /// In uz, this message translates to:
  /// **'1 dona uchun xarajat (svet, suv, ijara...)'**
  String get overheadField;

  /// No description provided for @overheadRecalcNote.
  ///
  /// In uz, this message translates to:
  /// **'Shu partiya mahsulotidan qilingan sotuvlarning foydasi yangi tannarx bo\'yicha qayta hisoblanadi.'**
  String get overheadRecalcNote;

  /// No description provided for @overheadSaved.
  ///
  /// In uz, this message translates to:
  /// **'Qo\'shimcha xarajat saqlandi'**
  String get overheadSaved;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['uz'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'uz':
      return AppLocalizationsUz();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
