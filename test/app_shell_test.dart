import 'package:elabd_concept/app/theme.dart';
import 'package:elabd_concept/core/widgets/glass.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'fakes.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('floating nav has 5 tabs and opens profile', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(await testApp());
    await tester.pumpAndSettle();

    for (final label in ['الرئيسية', 'المنيو', 'المساعد', 'طلباتي', 'حسابي']) {
      expect(find.byTooltip(label), findsOneWidget);
    }

    await openTab(tester, 'حسابي');
    expect(find.text('اللغة'), findsOneWidget);
    expect(find.text('المظهر'), findsOneWidget);
  });

  testWidgets('appearance switch turns the app dark and back', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(await testApp());
    await tester.pumpAndSettle();
    await openTab(tester, 'حسابي');

    BuildContext ctx() => tester.element(find.byType(AppBackground).first);

    await tapVisible(tester, find.text('غامق'));
    expect(Theme.of(ctx()).brightness, Brightness.dark);
    expect(ctx().tokens.bg, AppTokens.dark.bg);

    await tapVisible(tester, find.text('فاتح'));
    expect(Theme.of(ctx()).brightness, Brightness.light);
  });

  testWidgets('profile → about Sukkar', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(await testApp());
    await tester.pumpAndSettle();
    await openTab(tester, 'حسابي');
    await tapVisible(tester, find.text('عن سكّر'));
    expect(find.text('في سكّر تقدر'), findsOneWidget);
    expect(find.text('الصور من Unsplash'), findsOneWidget);
  });
}
