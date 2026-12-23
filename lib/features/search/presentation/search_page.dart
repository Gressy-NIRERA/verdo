import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/product_art.dart';
import '../../catalog/domain/entities/product.dart';
import '../../catalog/domain/usecases/catalog_usecases.dart';
import '../../cart/presentation/cart_bloc.dart';

class SearchCubit extends Cubit<List<Product>?> {
  final SearchProducts searchProducts;
  Timer? _timer;
  SearchCubit(this.searchProducts) : super(null);
  void query(String value) {
    _timer?.cancel();
    if (value.trim().isEmpty) { emit(null); return; }
    _timer = Timer(const Duration(milliseconds: 320), () async {
      final result = await searchProducts(value);
      result.fold((_) => emit(const []), emit);
    });
  }
  @override
  Future<void> close() { _timer?.cancel(); return super.close(); }
}

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  @override
  State<SearchPage> createState() => _SearchPageState();
}
class _SearchPageState extends State<SearchPage> {
  final controller = TextEditingController();
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Trouver du bon')),
    body: Column(children: [Padding(padding: const EdgeInsets.all(16), child: TextField(controller: controller, onChanged: context.read<SearchCubit>().query, autofocus: true, textInputAction: TextInputAction.search, decoration: InputDecoration(hintText: 'Un plat, un ingrédient…', prefixIcon: const Icon(Icons.search_rounded), suffixIcon: IconButton(onPressed: () { controller.clear(); context.read<SearchCubit>().query(''); }, tooltip: 'Effacer la recherche', icon: const Icon(Icons.close_rounded)), filled: true, fillColor: VerdoColors.surface, border: OutlineInputBorder(borderRadius: BorderRadius.circular(VerdoSpace.pill), borderSide: BorderSide.none)))),
      Expanded(child: BlocBuilder<SearchCubit, List<Product>?>(builder: (context, results) {
        if (results == null) return const Center(child: Text('Essayez « bowl » ou « frais »', style: TextStyle(color: VerdoColors.secondary)));
        if (results.isEmpty) return const Center(child: Text('Aucun produit trouvé', style: TextStyle(color: VerdoColors.secondary)));
        return ListView.separated(padding: const EdgeInsets.symmetric(horizontal: 16), itemCount: results.length, separatorBuilder: (_, _) => const SizedBox(height: 10), itemBuilder: (context, i) => _SearchResult(product: results[i]));
      })),
    ]));
}
class _SearchResult extends StatelessWidget {
  final Product product;
  const _SearchResult({required this.product});
  @override
  Widget build(BuildContext context) => Material(color: VerdoColors.surface, borderRadius: BorderRadius.circular(VerdoSpace.smallRadius), child: ListTile(minVerticalPadding: 8, leading: Container(width: 52, height: 52, decoration: BoxDecoration(color: VerdoColors.olive, borderRadius: BorderRadius.circular(12)), child: ProductArt(kind: product.image, size: 50)), title: Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)), subtitle: Text(product.category), trailing: Text('${product.price.toStringAsFixed(2)} €', style: const TextStyle(color: VerdoColors.price, fontWeight: FontWeight.w800)), onTap: () => context.push('/product/${product.id}')));
}
