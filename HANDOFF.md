# MINIBOSS TIKUVSEX — davom ettirish uchun yo'riqnoma

Bu fayl ishni boshqa akkaunt / yangi chatda davom ettirish uchun. Yangi
chatga shu faylni, `Tikuv sexi - Flutter TZ.docx` ni va loyiha papkasini
bering.

## Holat (2026-12-15)

- Flutter ilova TZ dagi 13 ta ekran guruhi bilan to'liq yozilgan
  (`lib/`, ~70 fayl). `flutter analyze` — 0 xato.
- **Haqiqiy backendga ulangan**: `https://189-74-101-44.sslip.io/api/v1`
  (Swagger: `/docs`, sxema: `/api/v1/openapi.json`). Boshqa server uchun:
  `flutter run --dart-define=API_URL=https://.../api/v1`.
- Kirish: telefon raqami + parol. Sinov foydalanuvchilari alohida faylda
  (`Tikuv sexi - foydalanuvchilar.txt`) — parollarni repoga yozmang.
- Mock server va `zz_probe.dart` o'chirildi.
- `flutter test` — 24/24 o'tadi; `flutter build web` — muvaffaqiyatli.
  (Bo'sh ro'yxat past ekranda overflow berardi — `paged_list.dart` da
  tuzatildi.)

## Hali qilinmagan / tekshirilmagan

1. **CORS**: server `http://localhost:*` origin'ini rad etadi
   ("Disallowed CORS origin"). Web versiya ishlashi uchun backendda
   ruxsat etilgan origin'lar ro'yxatiga dev manzil (masalan
   `http://localhost:8080`) va web joylanadigan domen qo'shilishi kerak.
   Header va metodlar allaqachon to'g'ri (`Idempotency-Key` ham bor).
   Android/iOS/desktop ga bu taalluqli emas.
2. Statistika (2026-12-15 da boshliq bilan jonli tekshirildi). OpenAPI
   sxemasida javoblar tiplanmagan (`{}`), shuning uchun faqat jonli javob
   bilan solishtirish mumkin.
   - **Mos keladi**: `overview.totals`, `production.by_stage` /
     `waiting_by_stage`, `workers.ranking` / `idle_active_workers`,
     `stock.raw_materials` (filial bo'yicha; `remaining_kg` satr).
   - **Hali bo'sh, kalitlar taxmin** (`_pick`): `production.by_model`,
     `by_day`; `stock.finished`; `sales.by_model` / `by_client` /
     `by_day`; `finance.by_filial_month` / `expenses_by_name`. Partiya va
     sotuv kiritilgach qayta tekshiring.
3. Tannarx va sof foyda (boshliq) qo'shildi:
   - Partiya sahifasi: `cost` (`CostOut`, sxema tiplangan) kartasi va
     "Qo'shimcha xarajat" formasi (`PUT /batches/{id}/overhead`).
   - Statistika: "Sof foyda" (`/stats/profit`) va "Tannarx"
     (`/stats/batch-costs`) tablari; umumiy ko'rinishda sotilgan mahsulot
     tannarxi va sof foyda.
   - **Jonli tekshirilmagan** (baza bo'sh): `profit.by_model` /
     `by_filial` / `by_day` qator kalitlari va `batch-costs` elementi
     (`BatchCostRow` tannarxni `cost` ichida ham, tekis ham o'qiydi).
     Partiya va sotuv kiritilgach solishtiring.

## Backend bilan farqlar (TZ ga nisbatan)

- "Sotuvchiga chiqarish" yo'q: sotuvchi to'g'ridan filial omboridan sotadi
  (`POST /sales`, FIFO). Ilovadan bu forma olib tashlangan.
- Har bir POST (`/auth/*` dan tashqari) `Idempotency-Key` bilan —
  `ApiClient.post` avtomatik qo'yadi; formalar o'z kalitini beradi.
- Qo'shimcha xizmat backendda har bosqichda (`extra_uzs`); ilova bitta
  maydon sifatida ko'rsatadi va hamma bosqichga bir xil yozadi.
- Brak izohi majburiy; bichuvda brak yo'q; brakni faqat o'chirish mumkin.
- Mijoz va foydalanuvchini o'chirish endpointi yo'q (foydalanuvchi —
  bloklanadi).

## Kod qayerda

- `lib/core/network/` — `ApiClient`, `AuthInterceptor` (401 → bitta refresh),
  xato formati (`details.fields: [{field, message}]`).
- `lib/features/*/*_models.dart` — `freezed` modellar. Oddiy javoblar
  `json_serializable` bilan, har maydon `@JsonKey(fromJson: j...)` orqali
  (`lib/core/network/json_keys.dart` — yumshoq o'quvchilar). Hisoblangan
  maydonli modellar (`GarmentModel`, `Batch`, `Payment`, statistika) va
  Input'larning `toJson` i qo'lda. Modelni o'zgartirgach:
  `dart run build_runner build`. `*.g.dart`/`*.freezed.dart` analyzer'dan
  chiqarilgan — ularni `flutter test` tekshiradi. Shaxsiy funksiya nomi
  `_<ro'yxat maydoni>` bo'lmasin (freezed shu nomni ichkarida ishlatadi).
- `lib/features/*/*_repository.dart` — barcha endpointlar.
- `lib/core/auth/access.dart` — rol × bo'lim × filial → ruxsat.
- `lib/l10n/app_uz.arb` — barcha matnlar.
- `test/fake_backend.dart` — widget testlar uchun soxta API.
