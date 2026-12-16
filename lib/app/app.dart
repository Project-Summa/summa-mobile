import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/tokens.dart';
import 'router.dart';
import 'theme.dart';

/// Scroll behavior with **fixed** content — no stretch/deform on overscroll (ADR-008).
///
/// Edge glow is the only overscroll feedback: a soft Material glow at the
/// top/bottom so the list feels native without moving or distorting cards.
class FixedScrollBehavior extends ScrollBehavior {
  const FixedScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return GlowingOverscrollIndicator(
      axisDirection: details.direction,
      color: Theme.of(context).colorScheme.primary,
      child: child,
    );
  }

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const ClampingScrollPhysics();
}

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
      scrollBehavior: const FixedScrollBehavior(),
      routerConfig: appRouter,
    );
  }
}
