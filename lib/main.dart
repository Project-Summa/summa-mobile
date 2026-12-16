import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'data/bootstrap.dart';
import 'data/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final container = ProviderContainer();
  await ensureLocalBootstrap(container.read(databaseProvider));
  container.dispose();

  runApp(const ProviderScope(child: SummaApp()));
}
