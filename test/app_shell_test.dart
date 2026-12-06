import 'package:elabd_concept/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('shell shows 5 tabs in Arabic and switches tabs', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ElAbdApp()));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('الرئيسية'), findsOneWidget);
    expect(find.text('المنيو'), findsWidgets);

    await tester.tap(find.text('حسابي'));
    await tester.pumpAndSettle();
    expect(find.text('اللغة'), findsOneWidget);
  });
}
