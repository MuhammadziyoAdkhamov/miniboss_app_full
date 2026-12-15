import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/api_failure.dart';
import '../network/providers.dart';
import 'session.dart';
import 'token_storage.dart';

/// Kirish holati.
sealed class AuthState {
  const AuthState();
}

/// Ilova ochildi, saqlangan token tekshirilmoqda.
final class AuthChecking extends AuthState {
  const AuthChecking();
}

final class SignedOut extends AuthState {
  const SignedOut();
}

final class SignedIn extends AuthState {
  const SignedIn({required this.me, required this.branches});

  final Me me;
  final List<Branch> branches;

  String branchName(int? id) {
    if (id == null) return '';
    for (final b in branches) {
      if (b.id == id) return b.name;
    }
    return '$id-filial';
  }
}

/// Kirish/chiqish va `GET /me`. Ilova qayta ochilganda saqlangan token
/// bilan avtomatik kiradi.
class AuthController extends Notifier<AuthState> {
  /// Oxirgi kirgan sessiya. Chiqishdan keyin router login'ga o'tguncha
  /// ekranlar shu qiymat bilan bir kadr chiziladi (xato chiqmaydi).
  SignedIn? lastSession;

  @override
  AuthState build() {
    unawaited(_restore());
    return const AuthChecking();
  }

  Future<void> _restore() async {
    final tokens = await ref.read(tokenStorageProvider).read();
    if (tokens == null) {
      state = const SignedOut();
      return;
    }
    try {
      state = await _loadSession();
    } on NetworkFailure {
      // Internet yo'q — tokenni o'chirmaymiz, keyingi ochilishda urinadi.
      state = const SignedOut();
    } on ApiFailure {
      await ref.read(tokenStorageProvider).clear();
      state = const SignedOut();
    }
  }

  Future<SignedIn> _loadSession() async {
    final api = ref.read(apiClientProvider);
    final me = Me.fromJson(await api.get('/me'));
    final branches = (await api.getList('/filials')).map(Branch.fromJson);
    return lastSession = SignedIn(me: me, branches: branches.toList());
  }

  /// Telefon raqami va parol bilan kirish. Xato bo'lsa [ApiFailure]
  /// tashlanadi (UI ko'rsatadi). Raqam har qanday ko'rinishda bo'lishi
  /// mumkin: `90 123 45 67`, `+998 90 123 45 67`.
  Future<void> login(String phone, String password) async {
    final api = ref.read(apiClientProvider);
    // Login so'roviga eski token qo'shilmasin.
    await ref.read(tokenStorageProvider).clear();
    final json = await api.post(
      '/auth/login',
      data: {'phone': phone.trim(), 'password': password},
    );
    await _saveTokens(json);
    state = await _loadSession();
  }

  /// O'z parolini o'zgartirish. Boshqa qurilmalardagi sessiyalar bekor
  /// bo'ladi, shu qurilma uchun yangi tokenlar keladi.
  Future<void> changePassword(String oldPassword, String newPassword) async {
    final json = await ref.read(apiClientProvider).post(
      '/me/password',
      data: {'old_password': oldPassword, 'new_password': newPassword},
    );
    await _saveTokens(json);
  }

  Future<void> _saveTokens(Map<String, dynamic> json) async {
    final access = json['access'];
    final refresh = json['refresh'];
    if (access is! String || refresh is! String) {
      throw const UnknownFailure("Server javobi noto'g'ri");
    }
    await ref
        .read(tokenStorageProvider)
        .write(AuthTokens(access: access, refresh: refresh));
  }

  Future<void> logout() async {
    final tokens = await ref.read(tokenStorageProvider).read();
    if (tokens != null) {
      try {
        await ref
            .read(apiClientProvider)
            .post('/auth/logout', data: {'refresh': tokens.refresh});
      } on ApiFailure {
        // Server javob bermasa ham lokal tokenlar o'chiriladi.
      }
    }
    await ref.read(tokenStorageProvider).clear();
    state = const SignedOut();
  }

  /// Refresh ham ishlamadi — `AuthInterceptor` chaqiradi.
  void onSessionExpired() {
    if (state is SignedIn) state = const SignedOut();
  }
}

final authControllerProvider =
    NotifierProvider<AuthController, AuthState>(AuthController.new);

/// Kirgan foydalanuvchi. Faqat `SignedIn` bo'lgan joyda o'qiladi.
final sessionProvider = Provider<SignedIn>((ref) {
  final state = ref.watch(authControllerProvider);
  if (state is SignedIn) return state;
  final last = ref.read(authControllerProvider.notifier).lastSession;
  if (last != null) return last;
  throw StateError('Foydalanuvchi kirmagan');
});
