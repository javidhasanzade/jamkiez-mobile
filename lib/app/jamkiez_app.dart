import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:jamkiez_mobile/app/router/app_router.dart';
import 'package:jamkiez_mobile/app/theme/app_theme.dart';

class JamKiezApp extends ConsumerWidget {
  const JamKiezApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'JamKiez',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      routerConfig: router,
    );
  }
}
