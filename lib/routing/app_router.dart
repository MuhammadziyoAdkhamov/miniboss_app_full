import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/auth/auth_controller.dart';
import '../core/domain/enums.dart';
import '../features/admin/activity_screen.dart';
import '../features/admin/users_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/home/home_screen.dart';
import '../features/models/models_screen.dart';
import '../features/payroll/payroll_screen.dart';
import '../features/production/batch_screen.dart';
import '../features/production/batches_screen.dart';
import '../features/sales/customers_screen.dart';
import '../features/sales/sale_wizard_screen.dart';
import '../features/sales/sales_screen.dart';
import '../features/sales/seller_stock_screen.dart';
import '../features/stats/stats_screen.dart';
import '../features/warehouse/expenses_screen.dart';
import '../features/warehouse/finished_screen.dart';
import '../features/warehouse/materials_screen.dart';
import '../features/warehouse/warehouse_hub_screen.dart';
import '../features/workers/workers_screen.dart';
import 'app_shell.dart';
import 'menu.dart';

/// Kirish holati o'zgarganda router redirect'ni qayta hisoblaydi.
class _AuthListenable extends ChangeNotifier {
  void ping() => notifyListeners();
}

/// Kirish, rol va yo'lga qarab yo'naltirish. Toza funksiya — testlanadi.
///
/// * token tekshirilmoqda → `/splash`;
/// * kirmagan → `/login`;
/// * kirgan, lekin `/login` yoki `/` da → rolning bosh ekrani;
/// * rol menyusida yo'q bo'lim → rolning bosh ekrani.
String? resolveRedirect(AuthState auth, String location) {
  if (auth is AuthChecking) return location == '/splash' ? null : '/splash';
  if (auth is SignedOut) return location == '/login' ? null : '/login';
  final role = (auth as SignedIn).me.role;
  if (location == '/login' || location == '/splash' || location == '/') {
    return homePathFor(role);
  }
  final section = sectionForPath(location);
  if (section == null) return null;
  final allowed = menuFor(role).any((m) => m.section == section);
  if (!allowed) return homePathFor(role);
  // Sotuvni faqat sotuvchi rasmiylashtiradi; boshliq sotuvlarni ko'radi xolos.
  if (location.startsWith('/sales/new') && role != Role.seller) return '/sales';
  return null;
}

int _id(GoRouterState state, String name) =>
    int.tryParse(state.pathParameters[name] ?? '') ?? 0;

/// Ilova routeri. Web'da har ekranning o'z URL manzili bor.
final routerProvider = Provider<GoRouter>((ref) {
  final listenable = _AuthListenable();
  ref.listen(authControllerProvider, (_, _) => listenable.ping());
  ref.onDispose(listenable.dispose);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: listenable,
    redirect: (context, state) =>
        resolveRedirect(ref.read(authControllerProvider), state.matchedLocation),
    errorBuilder: (context, state) => NotFoundScreen(onHome: () => context.go('/')),
    routes: [
      GoRoute(path: '/', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      ShellRoute(
        builder: (context, state, child) =>
            AppShell(location: state.matchedLocation, child: child),
        routes: [
          GoRoute(path: '/home', builder: (_, _) => const HomeScreen()),
          GoRoute(
            path: '/stats',
            builder: (_, state) => StatsScreen(
              initialTab: int.tryParse(state.uri.queryParameters['tab'] ?? '') ?? 0,
            ),
          ),
          GoRoute(
            path: '/production',
            builder: (_, _) => const BatchesScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (_, state) => BatchScreen(batchId: _id(state, 'id')),
              ),
            ],
          ),
          GoRoute(path: '/warehouse', builder: (_, _) => const WarehouseHubScreen()),
          GoRoute(path: '/materials', builder: (_, _) => const MaterialsScreen()),
          GoRoute(path: '/expenses', builder: (_, _) => const ExpensesScreen()),
          GoRoute(
            path: '/finished',
            builder: (_, _) => const FinishedScreen(),
            routes: [
              GoRoute(
                path: ':modelId',
                builder: (_, state) => MovementsScreen(modelId: _id(state, 'modelId')),
              ),
            ],
          ),
          GoRoute(path: '/workers', builder: (_, _) => const WorkersScreen()),
          GoRoute(path: '/models', builder: (_, _) => const ModelsScreen()),
          GoRoute(
            path: '/payroll',
            builder: (_, _) => const PayrollScreen(),
            routes: [
              GoRoute(
                path: ':workerId',
                builder: (_, state) {
                  final m = DateTime.tryParse('${state.uri.queryParameters['month']}-01');
                  final now = DateTime.now();
                  return PayrollDetailScreen(
                    workerId: _id(state, 'workerId'),
                    month: m ?? DateTime(now.year, now.month),
                  );
                },
              ),
            ],
          ),
          GoRoute(
            path: '/sales',
            builder: (_, _) => const SalesScreen(),
            routes: [
              GoRoute(path: 'new', builder: (_, _) => const SaleWizardScreen()),
            ],
          ),
          GoRoute(path: '/stock', builder: (_, _) => const SellerStockScreen()),
          GoRoute(
            path: '/customers',
            builder: (_, _) => const CustomersScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (_, state) => CustomerScreen(customerId: _id(state, 'id')),
              ),
            ],
          ),
          GoRoute(path: '/users', builder: (_, _) => const UsersScreen()),
          GoRoute(path: '/activity', builder: (_, _) => const ActivityScreen()),
        ],
      ),
    ],
  );
});
