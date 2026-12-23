import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/di/injection_container.dart';
import 'features/cart/presentation/cart_bloc.dart';

class VerdoApp extends StatelessWidget {
  const VerdoApp({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(create: (_) => sl<CartCubit>()..load(), child: MaterialApp.router(title: 'Verdo', debugShowCheckedModeBanner: false, theme: AppTheme.dark, routerConfig: appRouter));
}
