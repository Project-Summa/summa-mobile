import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/tokens.dart';
import 'router.dart';
import 'theme.dart';

/// Root widget. Accent is user-selectable (default purple, ADR-008).
class SummaApp extends ConsumerWidget {
  const SummaApp({super.key, this.accent = AccentPalette.purple});

  final Color accent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Summa',
      theme: buildTheme(accent: accent),
      darkTheme: buildDarkTheme(accent: accent),
      routerConfig: appRouter,
    );
  }
}
