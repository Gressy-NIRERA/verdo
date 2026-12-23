import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RetryPanel extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const RetryPanel({super.key, required this.message, required this.onRetry});
  @override
  Widget build(BuildContext context) => Center(child: Padding(
    padding: const EdgeInsets.all(VerdoSpace.x6),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      const Icon(Icons.wifi_off_rounded, color: VerdoColors.secondary, size: 40),
      const SizedBox(height: VerdoSpace.x3), Text(message, textAlign: TextAlign.center),
      const SizedBox(height: VerdoSpace.x3), FilledButton(onPressed: onRetry, child: const Text('Réessayer')),
    ]),
  ));
}

class ProductSkeleton extends StatelessWidget {
  const ProductSkeleton({super.key});
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: VerdoColors.surface, borderRadius: BorderRadius.circular(VerdoSpace.cardRadius)),
    child: Padding(padding: const EdgeInsets.all(16), child: Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Spacer(),
      Container(width: 54, height: 8, decoration: BoxDecoration(color: VerdoColors.secondary.withValues(alpha: .28), borderRadius: BorderRadius.circular(VerdoSpace.pill))),
      const SizedBox(height: 8),
      Container(width: double.infinity, height: 12, decoration: BoxDecoration(color: VerdoColors.secondary.withValues(alpha: .34), borderRadius: BorderRadius.circular(VerdoSpace.pill))),
      const SizedBox(height: 6),
      Container(width: 82, height: 12, decoration: BoxDecoration(color: VerdoColors.secondary.withValues(alpha: .22), borderRadius: BorderRadius.circular(VerdoSpace.pill))),
    ])),
  );
}
