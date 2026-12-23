import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProductArt extends StatelessWidget {
  final String kind;
  final double size;
  const ProductArt({super.key, required this.kind, this.size = 120});

  @override
  Widget build(BuildContext context) {
    final emoji = switch (kind) {
      'bowl' => '🥑', 'salad' => '🥗', 'pasta' => '🍝',
      'smoothie' => '🫐', 'soup' => '🥣', _ => '🥜',
    };
    final garnish = switch (kind) {
      'bowl' => '🥬  🫘', 'salad' => '🥒  🥑', 'pasta' => '🍅  🌿',
      'smoothie' => '🍓  🍇', 'soup' => '🥕  🌱', _ => '🌾  🍯',
    };
    return Semantics(
      label: 'Illustration originale : $kind',
      image: true,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(alignment: Alignment.center, children: [
          Container(
            width: size * .78,
            height: size * .78,
            decoration: BoxDecoration(
              color: VerdoColors.white.withValues(alpha: .7),
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: VerdoColors.darkText.withValues(alpha: .16), blurRadius: 20, offset: const Offset(0, 10))],
            ),
          ),
          Positioned(top: size * .23, child: Text(emoji, style: TextStyle(fontSize: size * .38))),
          Positioned(bottom: size * .13, child: Text(garnish, style: TextStyle(fontSize: size * .15))),
          Positioned(bottom: size * .04, child: Container(width: size * .62, height: size * .07, decoration: BoxDecoration(color: VerdoColors.darkText.withValues(alpha: .12), borderRadius: BorderRadius.circular(VerdoSpace.pill)))),
        ]),
      ),
    );
  }
}
