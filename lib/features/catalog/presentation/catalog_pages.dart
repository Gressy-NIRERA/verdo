import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/feedback.dart';
import '../../../core/widgets/product_art.dart';
import '../../cart/presentation/cart_bloc.dart';
import '../domain/entities/product.dart';
import 'catalog_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  String? category;
  @override
  void initState() { super.initState(); context.read<CatalogCubit>().load(); }
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: BlocBuilder<CatalogCubit, CatalogState>(builder: (context, state) {
    if (state is CatalogLoading) return const _HomeSkeleton();
    if (state is CatalogFailed) return RetryPanel(message: state.message, onRetry: () => context.read<CatalogCubit>().load());
    final all = (state as CatalogReady).products;
    if (all.isEmpty) return const Center(child: Text('Aucun produit disponible pour le moment.'));
    final featured = all.firstWhere((p) => p.favorite, orElse: () => all.first);
    final visible = category == null ? all : all.where((p) => p.category == category).toList();
    return CustomScrollView(slivers: [
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 8, 20, 16), child: Row(children: [
        _RoundAction(icon: Icons.menu_rounded, label: 'Ouvrir le menu', onTap: () {}),
        const Expanded(child: Center(child: Text('verdo', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900, letterSpacing: -1.5)))),
        const CircleAvatar(radius: 22, backgroundColor: VerdoColors.surface, child: Icon(Icons.person_outline_rounded, color: VerdoColors.white)),
      ]))),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: _HeroCard(product: featured))),
      SliverToBoxAdapter(child: SizedBox(height: 82, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.fromLTRB(16, 16, 16, 12), children: [
        _CategoryChip(label: 'Tout', icon: '✳', selected: category == null, onTap: () => setState(() => category = null)),
        ...['Repas', 'Frais', 'Boissons', 'Épicerie'].map((label) => _CategoryChip(label: label, icon: switch (label) {'Repas' => '🥗', 'Frais' => '🥬', 'Boissons' => '🫐', _ => '🌾'}, selected: category == label, onTap: () => setState(() => category = label))),
      ]))),
      SliverPadding(padding: const EdgeInsets.fromLTRB(16, 8, 16, 132), sliver: SliverLayoutBuilder(builder: (context, constraints) {
        final width = constraints.crossAxisExtent;
        return SliverGrid.builder(gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: width > 620 ? 3 : 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: width > 620 ? .85 : .72), itemCount: visible.length, itemBuilder: (context, i) => _ProductCard(product: visible[i]));
      })),
    ]);
  })));
}

class _HeroCard extends StatelessWidget {
  final Product product;
  const _HeroCard({required this.product});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: () => context.push('/product/${product.id}'), child: Hero(tag: 'product-${product.id}', child: Material(color: Colors.transparent, child: Container(height: 304, clipBehavior: Clip.antiAlias, decoration: BoxDecoration(color: VerdoColors.yellow, borderRadius: BorderRadius.circular(VerdoSpace.cardRadius)), child: Stack(children: [
    Positioned(left: 18, top: 16, child: Text('LE FAVORI DE LA SEMAINE', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: VerdoColors.darkText, fontWeight: FontWeight.w800, letterSpacing: 1.1))),
    Positioned(left: 14, top: 42, child: SizedBox(width: 220, child: Text(product.name.toUpperCase(), maxLines: 2, overflow: TextOverflow.ellipsis, style: GoogleFonts.anton(fontSize: 39, height: .96, color: VerdoColors.darkText)))),
    Positioned(right: -2, top: 69, child: ProductArt(kind: product.image, size: 190)),
    Positioned(left: 16, right: 74, bottom: 16, child: ClipRRect(borderRadius: BorderRadius.circular(VerdoSpace.pill), child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12), child: Container(height: 48, padding: const EdgeInsets.symmetric(horizontal: 14), color: VerdoColors.darkText.withValues(alpha: .14), child: Row(children: [Expanded(child: Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: VerdoColors.darkText, fontWeight: FontWeight.w600))), Text('${product.price.toStringAsFixed(2)} €', style: const TextStyle(color: VerdoColors.darkText, fontWeight: FontWeight.w900))]))))),
    Positioned(right: 12, bottom: 16, child: _RoundAction(icon: Icons.add_rounded, label: 'Ajouter ${product.name} au panier', onTap: () => _add(context, product))),
  ])))));
}

class _ProductCard extends StatelessWidget {
  final Product product;
  const _ProductCard({required this.product});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: () => context.push('/product/${product.id}'), child: Hero(tag: 'product-${product.id}', child: Material(color: Colors.transparent, child: Container(clipBehavior: Clip.antiAlias, decoration: BoxDecoration(color: _accent(product), borderRadius: BorderRadius.circular(VerdoSpace.cardRadius)), child: Stack(children: [
    Positioned(right: -7, top: 5, child: ProductArt(kind: product.image, size: 126)),
    Positioned(left: 14, right: 10, bottom: 15, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(product.category.toUpperCase(), style: const TextStyle(color: VerdoColors.darkText, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1)), const SizedBox(height: 4), Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: VerdoColors.darkText, fontSize: 16, fontWeight: FontWeight.w800, height: 1.05)), const SizedBox(height: 7), Text('${product.price.toStringAsFixed(2)} €', style: const TextStyle(color: VerdoColors.darkText, fontWeight: FontWeight.w900))])),
    Positioned(right: 8, bottom: 8, child: SizedBox(width: 48, height: 48, child: IconButton.filled(onPressed: () => _add(context, product), style: IconButton.styleFrom(backgroundColor: VerdoColors.darkText, foregroundColor: VerdoColors.white), icon: const Icon(Icons.add_rounded, size: 20), tooltip: 'Ajouter au panier'))),
  ])))));
}

void _add(BuildContext context, Product product) { HapticFeedback.selectionClick(); context.read<CartCubit>().add(product); }
Color _accent(Product p) => switch (p.image) {'salad' => VerdoColors.green, 'pasta' => VerdoColors.pink, 'smoothie' => VerdoColors.blue, 'soup' => VerdoColors.yellow, 'granola' => VerdoColors.olive, _ => VerdoColors.olive};

class _CategoryChip extends StatelessWidget {
  final String label, icon; final bool selected; final VoidCallback onTap;
  const _CategoryChip({required this.label, required this.icon, required this.selected, required this.onTap});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(right: 8), child: Semantics(button: true, selected: selected, label: 'Catégorie $label', child: ActionChip(onPressed: onTap, avatar: CircleAvatar(backgroundColor: selected ? VerdoColors.yellow : VerdoColors.surface, child: Text(icon, style: const TextStyle(fontSize: 14))), label: Text(label), backgroundColor: VerdoColors.surface, side: BorderSide(color: selected ? VerdoColors.green : Colors.transparent), labelStyle: const TextStyle(color: VerdoColors.white), padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 5))));
}
class _RoundAction extends StatelessWidget {
  final IconData icon; final String label; final VoidCallback onTap;
  const _RoundAction({required this.icon, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => Semantics(button: true, label: label, child: SizedBox(width: 48, height: 48, child: IconButton(onPressed: onTap, tooltip: label, style: IconButton.styleFrom(backgroundColor: VerdoColors.surface, foregroundColor: VerdoColors.white), icon: Icon(icon))));
}
class _HomeSkeleton extends StatelessWidget {
  const _HomeSkeleton();
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.all(16), child: Column(children: [const SizedBox(height: 56), const ProductSkeleton(), const SizedBox(height: 16), Expanded(child: GridView.count(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, children: const [ProductSkeleton(), ProductSkeleton(), ProductSkeleton(), ProductSkeleton()]))]));
}

class ProductDetailPage extends StatelessWidget {
  final String id;
  const ProductDetailPage({super.key, required this.id});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<CatalogCubit>().state;
    if (state is CatalogLoading) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    if (state is CatalogFailed) return Scaffold(body: RetryPanel(message: state.message, onRetry: () => context.read<CatalogCubit>().loadProduct(id)));
    if (state is! CatalogReady) return const SizedBox.shrink();
    final matches = state.products.where((p) => p.id == id);
    if (matches.isEmpty) return const Scaffold(body: Center(child: Text('Produit introuvable')));
    final product = matches.first;
    return Scaffold(body: Stack(children: [
      CustomScrollView(slivers: [
        SliverToBoxAdapter(child: Container(height: 340, color: VerdoColors.green, child: Stack(children: [
          Positioned(left: 18, top: 88, child: Text(product.name.toUpperCase(), style: GoogleFonts.anton(fontSize: 45, height: .9, color: VerdoColors.darkText), maxLines: 2, overflow: TextOverflow.ellipsis)),
          Positioned(right: 18, bottom: 6, child: Hero(tag: 'product-${product.id}', child: ProductArt(kind: product.image, size: 238))),
    Positioned(left: 16, top: MediaQuery.paddingOf(context).top + 8, child: _RoundAction(icon: Icons.arrow_back_rounded, label: 'Retour', onTap: () => context.pop())),
        ]))),
        SliverPadding(padding: const EdgeInsets.fromLTRB(20, 22, 20, 120), sliver: SliverToBoxAdapter(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(product.brand.toUpperCase(), style: const TextStyle(color: VerdoColors.secondary, fontSize: 11, letterSpacing: 1.1, fontWeight: FontWeight.w700)), const SizedBox(height: 6), Text(product.name.toUpperCase(), style: GoogleFonts.anton(fontSize: 30, height: .96))])), const SizedBox(width: 12), Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('${product.price.toStringAsFixed(2)} €', style: const TextStyle(color: VerdoColors.price, fontSize: 21, fontWeight: FontWeight.w900)), if (product.oldPrice case final double old) Text('${old.toStringAsFixed(2)} €', style: const TextStyle(color: VerdoColors.secondary, decoration: TextDecoration.lineThrough)), Text(product.weight, style: const TextStyle(color: VerdoColors.secondary, fontSize: 12))])]),
          const SizedBox(height: 8), Text('Prix au kilo · ingrédients frais', style: const TextStyle(color: VerdoColors.secondary, fontSize: 12)), const SizedBox(height: 20),
          Row(children: [Expanded(child: _InfoTile(title: 'NOTE', child: Text('★ ${product.rating}  ·  ${product.reviews} avis', style: const TextStyle(fontWeight: FontWeight.w700)))), const SizedBox(width: 12), Expanded(child: _InfoTile(title: 'NUTRITION', child: Text(product.nutrition.entries.map((e) => '${e.key.substring(0, 3)} ${e.value}').join(' · '), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700))))]),
          const SizedBox(height: 22), const Text('BON & SAIN', style: TextStyle(color: VerdoColors.green, fontSize: 12, fontWeight: FontWeight.w800, letterSpacing: 1)), const SizedBox(height: 8), Text(product.description, style: const TextStyle(color: VerdoColors.white, fontSize: 16, height: 1.55)),
        ]))),
      ]),
      Positioned(left: 20, right: 20, bottom: MediaQuery.paddingOf(context).bottom + 14, child: SizedBox(height: 56, child: FilledButton.icon(onPressed: () => _add(context, product), style: FilledButton.styleFrom(backgroundColor: VerdoColors.green, foregroundColor: VerdoColors.darkText), icon: const Icon(Icons.add_shopping_cart_rounded), label: const Text('AJOUTER AU PANIER', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .4))))),
    ]));
  }
}

class _InfoTile extends StatelessWidget {
  final String title; final Widget child;
  const _InfoTile({required this.title, required this.child});
  @override
  Widget build(BuildContext context) => Container(height: 82, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: VerdoColors.surface, borderRadius: BorderRadius.circular(VerdoSpace.smallRadius)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(color: VerdoColors.secondary, fontSize: 10, letterSpacing: .8)), const Spacer(), child]));
}
