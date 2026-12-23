import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/product_art.dart';
import 'cart_bloc.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Mon panier', style: TextStyle(fontWeight: FontWeight.w800))), body: BlocBuilder<CartCubit, CartState>(builder: (context, state) {
    if (state.loading) return const Center(child: CircularProgressIndicator());
    if (state.error != null && state.lines.isEmpty) return Center(child: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [Text(state.error!, textAlign: TextAlign.center), const SizedBox(height: 12), FilledButton(onPressed: () => context.read<CartCubit>().load(), child: const Text('Réessayer'))])));
    if (state.lines.isEmpty) return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [const ProductArt(kind: 'salad', size: 150), const SizedBox(height: 12), const Text('Votre panier attend du vert', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)), const SizedBox(height: 6), const Text('Ajoutez vos premières saveurs Verdo', style: TextStyle(color: VerdoColors.secondary))]));
    return Column(children: [Expanded(child: ListView.separated(padding: const EdgeInsets.all(16), itemCount: state.lines.length, separatorBuilder: (_, _) => const SizedBox(height: 12), itemBuilder: (context, index) {
      final line = state.lines[index];
      return Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: VerdoColors.surface, borderRadius: BorderRadius.circular(VerdoSpace.cardRadius)), child: Row(children: [Container(width: 74, height: 74, decoration: BoxDecoration(color: _tone(line.product.image), borderRadius: BorderRadius.circular(VerdoSpace.smallRadius)), child: ProductArt(kind: line.product.image, size: 70)), const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(line.product.name, style: const TextStyle(fontWeight: FontWeight.w800), maxLines: 2, overflow: TextOverflow.ellipsis), const SizedBox(height: 6), Text('${line.subtotal.toStringAsFixed(2)} €', style: const TextStyle(color: VerdoColors.price, fontWeight: FontWeight.w800)), const SizedBox(height: 5), Row(children: [IconButton(onPressed: () => context.read<CartCubit>().decrement(line.product.id), tooltip: 'Diminuer la quantité', icon: const Icon(Icons.remove_circle_outline), constraints: const BoxConstraints(minWidth: 48, minHeight: 48)), Text('${line.quantity}', style: const TextStyle(fontWeight: FontWeight.w700)), IconButton(onPressed: () => context.read<CartCubit>().increment(line.product.id), tooltip: 'Augmenter la quantité', icon: const Icon(Icons.add_circle_outline), constraints: const BoxConstraints(minWidth: 48, minHeight: 48))])])), IconButton(onPressed: () => context.read<CartCubit>().remove(line.product.id), tooltip: 'Retirer ${line.product.name}', icon: const Icon(Icons.delete_outline_rounded, color: VerdoColors.secondary), constraints: const BoxConstraints(minWidth: 48, minHeight: 48))]));
    })), Container(padding: EdgeInsets.fromLTRB(20, 18, 20, MediaQuery.paddingOf(context).bottom + 16), decoration: const BoxDecoration(color: VerdoColors.surface, borderRadius: BorderRadius.vertical(top: Radius.circular(VerdoSpace.cardRadius))), child: Row(children: [const Expanded(child: Text('TOTAL', style: TextStyle(color: VerdoColors.secondary, letterSpacing: 1, fontWeight: FontWeight.w700))), Text('${state.total.toStringAsFixed(2)} €', style: const TextStyle(color: VerdoColors.yellow, fontSize: 24, fontWeight: FontWeight.w900))]))]);
  }));
  Color _tone(String image) => switch (image) {'pasta' => VerdoColors.pink, 'smoothie' => VerdoColors.blue, 'soup' => VerdoColors.yellow, _ => VerdoColors.olive};
}
