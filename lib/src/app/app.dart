import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sales_manager_flutter/src/app/router.dart';
import 'package:sales_manager_flutter/src/core/theme/app_theme.dart';

class SalesManagerApp extends ConsumerWidget {
  const SalesManagerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Sales Manager CRM',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: appRouter,
    );
  }
}
