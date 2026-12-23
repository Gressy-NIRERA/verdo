import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../features/catalog/presentation/catalog_pages.dart';
import '../../features/catalog/presentation/catalog_bloc.dart';
import '../../features/cart/presentation/cart_page.dart';
import '../../features/cart/presentation/cart_bloc.dart';
import '../../features/search/presentation/search_page.dart';
import '../di/injection_container.dart';
import '../theme/app_theme.dart';

final appRouter = GoRouter(initialLocation: '/', routes: [
  ShellRoute(builder: (context, state, child) => _MainShell(location: state.uri.path, child: child), routes: [
    GoRoute(path: '/', builder: (context, state) => BlocProvider(create: (_) => sl<CatalogCubit>(), child: const HomePage())),
    GoRoute(path: '/cart', builder: (context, state) => const CartPage()),
  ]),
  GoRoute(path: '/search', builder: (context, state) => BlocProvider(create: (_) => sl(), child: const SearchPage())),
  GoRoute(path: '/product/:id', builder: (context, state) {
    final id = state.pathParameters['id']!;
    return BlocProvider(create: (_) => sl<CatalogCubit>()..loadProduct(id), child: ProductDetailPage(id: id));
  }),
]);

class _MainShell extends StatelessWidget {
  final String location;
  final Widget child;
  const _MainShell({required this.location, required this.child});
  @override
  Widget build(BuildContext context) => Builder(builder: (context) {
    final cart = context.watch<CartCubit>();
    return Scaffold(body: Stack(children: [Positioned.fill(child: child), Positioned(left: 20, right: 78, bottom: MediaQuery.paddingOf(context).bottom + 12, child: SafeArea(top: false, child: ClipRRect(borderRadius: BorderRadius.circular(VerdoSpace.pill), child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18), child: Container(height: 62, decoration: BoxDecoration(color: VerdoColors.surface.withValues(alpha: .88), border: Border.all(color: VerdoColors.white.withValues(alpha: .08)), borderRadius: BorderRadius.circular(VerdoSpace.pill)), child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
      _NavButton(icon: Icons.home_rounded, label: 'Accueil', active: location == '/', onTap: () => context.go('/')),
      _NavButton(icon: Icons.local_offer_outlined, label: 'Promos', active: false, onTap: () => context.go('/')),
      _NavButton(icon: Icons.shopping_basket_outlined, label: 'Panier', badge: cart.state.count, active: location == '/cart', onTap: () => context.go('/cart')),
    ]))))), Positioned(right: 18, bottom: MediaQuery.paddingOf(context).bottom + 18, child: Semantics(button: true, label: 'Rechercher', child: SizedBox(width: 52, height: 52, child: IconButton.filled(onPressed: () => context.push('/search'), tooltip: 'Rechercher', style: IconButton.styleFrom(backgroundColor: VerdoColors.yellow, foregroundColor: VerdoColors.darkText), icon: const Icon(Icons.search_rounded)))))]));
  });
}
class _NavButton extends StatelessWidget {
  final IconData icon; final String label; final bool active; final int badge; final VoidCallback onTap;
  const _NavButton({required this.icon, required this.label, required this.onTap, this.active = false, this.badge = 0});
  @override
  Widget build(BuildContext context) => Semantics(button: true, label: badge > 0 ? '$label, $badge articles' : label, selected: active, child: IconButton(onPressed: onTap, tooltip: label, constraints: const BoxConstraints(minWidth: 48, minHeight: 48), icon: AnimatedScale(scale: badge > 0 ? 1 : .96, duration: const Duration(milliseconds: 180), child: Badge(isLabelVisible: badge > 0, label: Text('$badge'), child: Icon(icon, color: active ? VerdoColors.yellow : VerdoColors.white)))));
}
