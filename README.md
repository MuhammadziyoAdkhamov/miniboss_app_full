# MINIBOSS TIKUVSEX

3 filialli tikuv sexi uchun Flutter ilova: xomashyo, 8 bosqichli ishlab chiqarish,
ombor, sotuv va hodimlar oyligi. Android telefon/planshet va web (Chrome, Edge).

## Ishga tushirish

```sh
flutter pub get                      # ARB dan lokalizatsiya ham yaratiladi
flutter run                          # staging backend: https://189-74-101-44.sslip.io/api/v1
flutter run -d chrome                # web
flutter run --dart-define=API_URL=https://server.uz/api/v1   # boshqa server
flutter analyze
flutter test                         # soxta backend bilan (tarmoqsiz)
flutter build apk --release --dart-define=API_URL=...
flutter build web --release --dart-define=API_URL=...
```

Kirish: telefon raqami (`90 000 00 00`, `+998 90 000 00 00` — farqi yo'q)
va parol. Web'da URL'lar `#` siz — serverda barcha yo'llarni `index.html`
ga qaytarish sozlanishi kerak. Davom ettirish uchun: `HANDOFF.md`.

## Tuzilma

```
lib/
  core/
    auth/        kirish, token, rol → ruxsat (access.dart), filial tanlash
    network/     dio, AuthInterceptor (401 → bitta refresh), ApiFailure, mock/
    format/      1 250 000 so'm, $1 250,00, 12,5 kg
    ui/          tema, qayta ishlatiladigan vidjetlar (forma, ro'yxat, holatlar)
  features/      auth, home, production, models, workers, warehouse,
                 sales, payroll, admin (foydalanuvchilar, lenta), stats
  routing/       go_router, rol menyusi, adaptiv shell
  l10n/          app_uz.arb (barcha matnlar)
```

Har bir feature: `*_models.dart` (JSON ↔ model), `*_repository.dart` (endpointlar),
ekranlar va formalar.

## TZ bo'yicha asosiy qarorlar

- **Ikki marta yozilmaslik** — `FormSubmitMixin`: har "Saqlash" uchun UUID, tarmoq
  xatosida xuddi shu kalit bilan qayta urinish, server javob bergach yangi kalit.
- **Xatolar** — 422/409 `details.field` (yoki `details.fields`) bo'yicha maydon
  ostida, qolganlari snackbar. 403/5xx/429 uchun TZ matnlari.
- **Kutayotgan son** serverdan keladi; ilova faqat chegarani ko'rsatadi va
  "Saqlash" ni o'chiradi.
- **Ko'rish rejimi** — `accessFor(role, section, branch)`; bosh manager 2/3-filialda,
  omborchi Modellarda faqat ko'radi.
- **Moslashuv** — 600 px dan tor: pastda menyu (4 + "Yana"); keng: NavigationRail,
  jadval ko'rinishi, formalar o'ng panelda.

## Backend

Swagger: `https://189-74-101-44.sslip.io/docs`. Endpointlar
`lib/features/*/*_repository.dart` da. Ro'yxatlar `?page=&limit=` →
`{ items, total }`. Xato: `{error: {code, message, details: {fields: [...]}}}`.
TZ dan farqlar — `HANDOFF.md` da.
