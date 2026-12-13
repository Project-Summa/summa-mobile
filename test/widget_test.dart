import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:summa_mobile/app/app.dart';

void main() {
  testWidgets('dashboard shows budget hero and activity', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SummaApp()));
    await tester.pumpAndSettle();

    expect(find.text('Monthly Budget'), findsOneWidget);
    expect(find.text('All activity'), findsOneWidget);
    expect(find.text('Restaurant'), findsOneWidget);
    expect(find.textContaining('€'), findsWidgets);
  });
}
