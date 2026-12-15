// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get appTitle => 'MINIBOSS TIKUVSEX';

  @override
  String get loading => 'Yuklanmoqda';

  @override
  String get retry => 'Qayta urinish';

  @override
  String get add => 'Qo\'shish';

  @override
  String get edit => 'Tahrirlash';

  @override
  String get delete => 'O\'chirish';

  @override
  String get cancel => 'Bekor qilish';

  @override
  String get close => 'Yopish';

  @override
  String get save => 'Saqlash';

  @override
  String get saving => 'Saqlanmoqda';

  @override
  String get saved => 'Saqlandi';

  @override
  String get deleted => 'O\'chirildi';

  @override
  String get search => 'Qidirish';

  @override
  String get nothingFound => 'Hech narsa topilmadi';

  @override
  String get more => 'Yana';

  @override
  String get all => 'Hammasi';

  @override
  String get allBranches => 'Hammasi';

  @override
  String get branch => 'Filial';

  @override
  String get profile => 'Profil';

  @override
  String get logout => 'Chiqish';

  @override
  String get viewOnly => 'Faqat ko\'rish';

  @override
  String get pickBranchToEdit =>
      'Qo\'shish va tahrirlash uchun tepadan filialni tanlang';

  @override
  String get noInternet => 'Internet yo\'q';

  @override
  String get fieldRequired => 'To\'ldiring';

  @override
  String get mustBePositive => '0 dan katta bo\'lishi kerak';

  @override
  String confirmDeleteMessage(String what) {
    return '«$what» o\'chirilsinmi? Bu amalni qaytarib bo\'lmaydi.';
  }

  @override
  String get date => 'Sana';

  @override
  String get note => 'Izoh';

  @override
  String get name => 'Nomi';

  @override
  String get color => 'Rangi';

  @override
  String get phone => 'Telefon';

  @override
  String get fullName => 'F.I.Sh.';

  @override
  String get currency => 'Valyuta';

  @override
  String get currencyUzs => 'so\'m';

  @override
  String get currencyUsd => '\$';

  @override
  String get qty => 'Dona';

  @override
  String get pcsUnit => 'dona';

  @override
  String get total => 'Jami';

  @override
  String get amount => 'Summa';

  @override
  String get period => 'Davr';

  @override
  String get month => 'Oy';

  @override
  String get monthNames =>
      'Yanvar,Fevral,Mart,Aprel,May,Iyun,Iyul,Avgust,Sentabr,Oktabr,Noyabr,Dekabr';

  @override
  String get positionLabel => 'Lavozim';

  @override
  String get statusLabel => 'Holati';

  @override
  String rateLine(String rate) {
    return 'kurs $rate';
  }

  @override
  String approxUzs(String amount, String rate) {
    return '≈ $amount (kurs $rate)';
  }

  @override
  String get rateLoading => 'Kurs olinmoqda…';

  @override
  String get errorNoInternet => 'Internet yo\'q. Qayta urinib ko\'ring';

  @override
  String get errorForbidden => 'Bu amalga ruxsatingiz yo\'q';

  @override
  String get errorRateLimited => '15 daqiqadan keyin urinib ko\'ring';

  @override
  String get errorServer => 'Serverda xato, keyinroq urinib ko\'ring';

  @override
  String get errorUnknown => 'Xatolik yuz berdi';

  @override
  String get errorInvalidCredentials => 'Login yoki parol noto\'g\'ri';

  @override
  String get imageTooLarge => 'Rasm hajmi 5 MB dan oshmasligi kerak';

  @override
  String get roleBoss => 'Boshliq';

  @override
  String get roleHeadManager => 'Bosh manager';

  @override
  String get roleAssistantManager => 'Yordamchi manager';

  @override
  String get roleStorekeeper => 'Omborchi';

  @override
  String get roleSeller => 'Sotuvchi';

  @override
  String get stageBichuv => 'Bichuv';

  @override
  String get stageOverlok => 'Overlok';

  @override
  String get stageTikuv => 'Tikuv';

  @override
  String get stageRaspa => 'Raspa';

  @override
  String get stageChistka => 'Chistka';

  @override
  String get stagePiston => 'Piston';

  @override
  String get stageDazmol => 'Dazmol';

  @override
  String get stageUpakovka => 'Upakovka';

  @override
  String get posBichuvchi => 'Bichuvchi';

  @override
  String get posOverlokchi => 'Overlokchi';

  @override
  String get posTikuvchi => 'Tikuvchi';

  @override
  String get posRaspachi => 'Raspachi';

  @override
  String get posChistkachi => 'Chistkachi';

  @override
  String get posPistonchi => 'Pistonchi';

  @override
  String get posDazmolchi => 'Dazmolchi';

  @override
  String get posUpakovkachi => 'Upakovkachi';

  @override
  String get navHome => 'Bosh sahifa';

  @override
  String get navStats => 'Statistika';

  @override
  String get navProduction => 'Ishlab chiqarish';

  @override
  String get navWarehouse => 'Ombor';

  @override
  String get navMaterials => 'Xomashyo';

  @override
  String get navExpenses => 'Xarajatlar';

  @override
  String get navFinished => 'Tayyor mahsulot';

  @override
  String get navWorkers => 'Hodimlar';

  @override
  String get navModels => 'Modellar';

  @override
  String get navPayroll => 'Oylik';

  @override
  String get navSales => 'Sotuv';

  @override
  String get navSellerStock => 'Zaxiram va narxlar';

  @override
  String get navCustomers => 'Mijozlar';

  @override
  String get navUsers => 'Foydalanuvchilar';

  @override
  String get navActivity => 'Faoliyat lentasi';

  @override
  String get navAssistantsActivity => 'Yordamchilar faoliyati';

  @override
  String packedOf(String done, String total) {
    return 'Tayyor: $done / $total dona';
  }

  @override
  String get allPacked => 'Hammasi qadoqlandi';

  @override
  String get notCutYet => 'Hali bichilmagan';

  @override
  String get nothingWaiting => 'Kutayotgan ish yo\'q';

  @override
  String get quickActions => 'Tezkor amallar';

  @override
  String get tabProduction => 'Partiyalar';

  @override
  String get tabFinished => 'Tayyor';

  @override
  String get tabSellerStock => 'Zaxira';

  @override
  String get loginSubtitle => 'Tikuv sexi boshqaruvi';

  @override
  String get loginWelcome => 'Xush kelibsiz';

  @override
  String get loginPrompt => 'Telefon raqamingiz va parolingizni kiriting';

  @override
  String get loginHelp =>
      'Parolni unutgan bo\'lsangiz, boshliqqa murojaat qiling — u yangi parol beradi.';

  @override
  String get password => 'Parol';

  @override
  String get showPassword => 'Parolni ko\'rsatish';

  @override
  String get hidePassword => 'Parolni yashirish';

  @override
  String get signIn => 'Kirish';

  @override
  String get pageNotFound => 'Sahifa topilmadi';

  @override
  String get goHome => 'Bosh sahifaga';

  @override
  String get newBatch => 'Yangi partiya';

  @override
  String get batch => 'Partiya';

  @override
  String get batchCode => 'Kod';

  @override
  String get model => 'Model';

  @override
  String get cutQty => 'Bichilgan';

  @override
  String get cutQtyShort => 'bichilgan';

  @override
  String get stagesWaiting => 'Bosqichlarda kutayotgan';

  @override
  String get statusOpen => 'Ochiq';

  @override
  String get statusClosed => 'Yakunlangan';

  @override
  String get emptyBatches => 'Hali partiya yo\'q';

  @override
  String get modelNotChosen => 'Model tanlanmagan';

  @override
  String get openBatches => 'Ochiq partiyalar';

  @override
  String get waitingInStages => 'Bosqichlarda kutayotgan';

  @override
  String get todayDone => 'Bugun bajarilgan ish';

  @override
  String get noLotsWithStock =>
      'Qoldig\'i bor xomashyo yo\'q. Avval xomashyo qo\'shing';

  @override
  String get addLot => 'Yana lot';

  @override
  String get materialLot => 'Xomashyo loti';

  @override
  String remainingLabel(String value) {
    return 'Qoldiq: $value';
  }

  @override
  String get removeRow => 'Qatorni olib tashlash';

  @override
  String get kg => 'Kg';

  @override
  String stockedMessage(String qty) {
    return 'Omborga tushdi: $qty dona';
  }

  @override
  String noWorkersForPosition(String position) {
    return '$position lavozimida faol hodim yo\'q. Avval hodim qo\'shing';
  }

  @override
  String waitingLabel(String qty) {
    return 'Kutayotgan: $qty dona';
  }

  @override
  String get emptyModels => 'Hali model yo\'q';

  @override
  String get addWorkerRow => 'Yana hodim';

  @override
  String get worker => 'Hodim';

  @override
  String lineAmount(String qty, String rate, String sum) {
    return '$qty × $rate = $sum';
  }

  @override
  String maxLabel(String value) {
    return 'Ko\'pi bilan: $value';
  }

  @override
  String get done => 'Bajarildi';

  @override
  String get defect => 'Brak';

  @override
  String get doneCount => 'Bajarilgan';

  @override
  String get waiting => 'Kutayotgan';

  @override
  String get stages => 'Bosqichlar';

  @override
  String get history => 'Yozuvlar tarixi';

  @override
  String get stageSkipped => 'o\'tkazib yuboriladi';

  @override
  String get editRecord => 'Yozuvni tahrirlash';

  @override
  String get noRecordsYet => 'Hali yozuv yo\'q';

  @override
  String get newModel => 'Yangi model';

  @override
  String get extraServiceOptional => 'Qo\'shimcha xizmat (ixtiyoriy)';

  @override
  String get totalRatePerPiece => 'Bir dona uchun jami ish haqi';

  @override
  String get camera => 'Kamera';

  @override
  String get gallery => 'Galereya';

  @override
  String get chooseFile => 'Fayl tanlash';

  @override
  String get parts => 'Qismlar';

  @override
  String removePart(String part) {
    return '«$part» qismini olib tashlash';
  }

  @override
  String get partName => 'Qism nomi';

  @override
  String get addPart => 'Qism';

  @override
  String get stagePrices => 'Bosqichlar va narxlar';

  @override
  String get priceUzs => 'Narx (so\'m)';

  @override
  String get dtfOptional => 'DTF narxi (ixtiyoriy)';

  @override
  String get makeInactive => 'Nofaol qilish';

  @override
  String get makeActive => 'Faol qilish';

  @override
  String get inactive => 'Nofaol';

  @override
  String perPieceRate(String value) {
    return '1 dona: $value';
  }

  @override
  String get newWorker => 'Yangi hodim';

  @override
  String get dismiss => 'Ishdan bo\'shatish';

  @override
  String confirmDismiss(String name) {
    return '$name ishdan bo\'shatilsinmi? U ro\'yxatda \"Bo\'shagan\" bo\'lib qoladi.';
  }

  @override
  String get hiredAt => 'Ishga kirgan sana';

  @override
  String get statusActive => 'Faol';

  @override
  String get statusDismissed => 'Bo\'shagan';

  @override
  String get emptyWorkers => 'Hali hodim yo\'q';

  @override
  String thisMonth(String month) {
    return 'Shu oy: $month';
  }

  @override
  String get earned => 'Ish haqi';

  @override
  String get advance => 'Avans';

  @override
  String get balance => 'Qoldiq';

  @override
  String get newMaterial => 'Xomashyo qo\'shish';

  @override
  String get remainingTotal => 'Qoldiq / jami';

  @override
  String get pricePerKg => '1 kg narxi';

  @override
  String get clear => 'Tozalash';

  @override
  String get withStock => 'Qoldig\'i bor';

  @override
  String get dateRange => 'Sana oralig\'i';

  @override
  String get emptyMaterials => 'Hali xomashyo yo\'q';

  @override
  String get volumeKg => 'Hajmi (kg)';

  @override
  String get newExpense => 'Xarajat qo\'shish';

  @override
  String get emptyExpenses => 'Hali xarajat yo\'q';

  @override
  String get emptyFinished => 'Tayyor mahsulot yo\'q';

  @override
  String get finishedTotal => 'Jami qoldiq';

  @override
  String get movements => 'Harakatlar';

  @override
  String get noMovements => 'Harakat yo\'q';

  @override
  String get addModelRow => 'Yana model';

  @override
  String greeting(String name) {
    return 'Salom, $name!';
  }

  @override
  String get materialRemaining => 'Xomashyo qoldig\'i';

  @override
  String get finishedRemaining => 'Tayyor mahsulot qoldig\'i';

  @override
  String get sell => 'Sotish';

  @override
  String get newSale => 'Yangi sotuv';

  @override
  String get emptySales => 'Hali sotuv yo\'q';

  @override
  String get cancelSale => 'Sotuvni bekor qilish';

  @override
  String confirmCancelSale(String qty) {
    return 'Sotuv bekor qilinsinmi? $qty zaxiraga qaytadi.';
  }

  @override
  String get saleCancelled => 'Sotuv bekor qilindi, mahsulot zaxiraga qaytdi';

  @override
  String get cancelled => 'Bekor qilingan';

  @override
  String get myStock => 'Zaxiram';

  @override
  String get todaySales => 'Bugungi sotuv';

  @override
  String get soldMessage => 'Sotildi';

  @override
  String get stepCustomer => 'Mijoz';

  @override
  String get stepProducts => 'Mahsulotlar';

  @override
  String get stepTotal => 'Jami';

  @override
  String get back => 'Orqaga';

  @override
  String get next => 'Keyingi';

  @override
  String get searchCustomer => 'Mijozni qidirish';

  @override
  String get newCustomer => 'Yangi mijoz';

  @override
  String get emptyCustomers => 'Hali mijoz yo\'q';

  @override
  String get emptyStock => 'Zaxirangizda mahsulot yo\'q';

  @override
  String get priceNotSet => 'Narx qo\'yilmagan';

  @override
  String get count => 'Soni';

  @override
  String stockLabel(String value) {
    return 'Zaxira: $value';
  }

  @override
  String get price => 'Narx';

  @override
  String get customerName => 'Ism';

  @override
  String get giveAdvance => 'Avans berish';

  @override
  String get paySalary => 'Oylik berish';

  @override
  String get carryOver => 'O\'tgan oydan';

  @override
  String get worked => 'Ishladi';

  @override
  String get paid => 'Berildi';

  @override
  String get emptyPayroll => 'Bu oyda hodim yo\'q';

  @override
  String get prevMonth => 'Oldingi oy';

  @override
  String get nextMonth => 'Keyingi oy';

  @override
  String get workDone => 'Bajarilgan ishlar';

  @override
  String get payments => 'To\'lovlar';

  @override
  String get noPayments => 'To\'lov yo\'q';

  @override
  String get salary => 'Oylik';

  @override
  String get amountUzs => 'Summa (so\'m)';

  @override
  String get newUser => 'Yangi foydalanuvchi';

  @override
  String get block => 'Bloklash';

  @override
  String get unblock => 'Blokdan chiqarish';

  @override
  String get blocked => 'Bloklangan';

  @override
  String get resetPassword => 'Parolni tiklash';

  @override
  String get roleLabel => 'Rol';

  @override
  String get emptyUsers => 'Foydalanuvchi yo\'q';

  @override
  String get newPassword => 'Yangi parol';

  @override
  String get passwordMin8 => 'Kamida 8 belgi';

  @override
  String get user => 'Foydalanuvchi';

  @override
  String get allUsers => 'Hamma foydalanuvchilar';

  @override
  String get field => 'Maydon';

  @override
  String get before => 'Oldin';

  @override
  String get after => 'Keyin';

  @override
  String get emptyActivity => 'Hali faoliyat yo\'q';

  @override
  String get edited => 'Tahrirlangan';

  @override
  String get statsOverview => 'Umumiy';

  @override
  String get statsWorkers => 'Faol hodimlar';

  @override
  String get statsFinance => 'Moliya';

  @override
  String get periodToday => 'Bugun';

  @override
  String get periodWeek => 'Hafta';

  @override
  String get periodMonth => 'Oy';

  @override
  String get periodRange => 'Oraliq';

  @override
  String get statProduced => 'Ishlab chiqarildi';

  @override
  String get statSold => 'Sotildi';

  @override
  String get statMaterialPurchase => 'Xomashyo xaridi';

  @override
  String get statPayroll => 'Ish haqi';

  @override
  String get statProfit => 'Sodda foyda';

  @override
  String get profitNote => 'taxminiy, kassa usulida';

  @override
  String get dailyProduction => 'Kunlik ishlab chiqarish';

  @override
  String get byModel => 'Model bo\'yicha';

  @override
  String get defectsByStage => 'Brak (bosqich bo\'yicha)';

  @override
  String get activeWorkers => 'faol hodim';

  @override
  String get byPosition => 'Lavozim bo\'yicha';

  @override
  String get ranking => 'Reyting (ish haqi bo\'yicha)';

  @override
  String get idleWorkers => 'Davr ichida ishi bo\'lmagan faol hodimlar';

  @override
  String get noIdleWorkers => 'Hamma hodimlarda ish bor';

  @override
  String get finishedByBranch => 'Tayyor mahsulot (filial × model)';

  @override
  String get dailySales => 'Kunlik sotuv';

  @override
  String get byCustomer => 'Mijoz bo\'yicha';

  @override
  String get revenue => 'Tushum';

  @override
  String get byMonths => 'Oylar kesimida';

  @override
  String get expensesByName => 'Xarajatlar (nomi bo\'yicha)';

  @override
  String get noDataForPeriod => 'Bu davrda ma\'lumot yo\'q';

  @override
  String get day => 'kun';

  @override
  String get modelDeactivatedInstead =>
      'Model partiyada ishlatilgan — o\'chirilmadi, nofaol qilindi';

  @override
  String get defectReason => 'Izoh (sababi)';

  @override
  String negativeBalanceWarning(String balance) {
    return 'Saqlandi. Diqqat: hodim qoldig\'i manfiy — $balance';
  }

  @override
  String get phoneLogin => 'Telefon raqami (login)';

  @override
  String get phoneNumber => 'Telefon raqami';

  @override
  String get phoneHint => 'Masalan: 90 000 00 00';

  @override
  String get changePassword => 'Parolni o\'zgartirish';

  @override
  String get oldPassword => 'Eski parol';

  @override
  String get repeatPassword => 'Yangi parolni takrorlang';

  @override
  String get passwordsDontMatch => 'Parollar mos emas';

  @override
  String get passwordChanged =>
      'Parol o\'zgartirildi. Boshqa qurilmalarda qayta kirish kerak';

  @override
  String get moveProduction => 'Upakovkadan kirim';

  @override
  String get moveSale => 'Sotuv';

  @override
  String get moveSaleCancel => 'Sotuv bekor qilindi (qaytdi)';

  @override
  String get statsNetProfit => 'Sof foyda';

  @override
  String get statsBatchCosts => 'Tannarx';

  @override
  String get netProfitNote => 'tushum − sotilgan mahsulot tannarxi';

  @override
  String get statCostOfGoods => 'Sotilgan mahsulot tannarxi';

  @override
  String get costLabel => 'Tannarx';

  @override
  String get profitLabel => 'Foyda';

  @override
  String get margin => 'Marja';

  @override
  String get byBranch => 'Filial bo\'yicha';

  @override
  String get dailyProfit => 'Kunlik sof foyda';

  @override
  String get unitCost => '1 dona tannarxi';

  @override
  String get materialUnit => 'Mato ulushi';

  @override
  String get wagesUnit => 'Bo\'limlar haqi';

  @override
  String get productionUnit => 'Ishlab chiqarish';

  @override
  String get overheadUnit => 'Qo\'shimcha xarajat';

  @override
  String get perUnitNote => '1 dona uchun';

  @override
  String get materialTotal => 'Partiyaga ketgan mato';

  @override
  String get wagesByStage => 'Bo\'limlar haqi (bosqich bo\'yicha)';

  @override
  String get producedShort => 'Ishlab chiqarildi';

  @override
  String get soldShort => 'Sotildi';

  @override
  String get inStockShort => 'Omborda';

  @override
  String get onlyInStock => 'Faqat omborda borlari';

  @override
  String get noBatchCosts => 'Tannarxi hisoblangan partiya yo\'q';

  @override
  String get setOverhead => 'Qo\'shimcha xarajat';

  @override
  String get overheadField => '1 dona uchun xarajat (svet, suv, ijara...)';

  @override
  String get overheadRecalcNote =>
      'Shu partiya mahsulotidan qilingan sotuvlarning foydasi yangi tannarx bo\'yicha qayta hisoblanadi.';

  @override
  String get overheadSaved => 'Qo\'shimcha xarajat saqlandi';
}
