import 'package:elabd_concept/core/utils/price_format.dart';
import 'package:elabd_concept/core/widgets/pill_button.dart';
import 'package:elabd_concept/features/menu/data/supabase_menu_repository.dart';
import 'package:elabd_concept/features/menu/presentation/menu_providers.dart';
import 'package:elabd_concept/l10n/gen/app_localizations_ar.dart';
import 'package:elabd_concept/l10n/gen/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'fakes.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('formatPrice', () {
    test('Arabic puts the currency after the amount', () {
      expect(formatPrice(AppLocalizationsAr(), 1040), '1,040 ج.م');
    });
    test('English puts the currency before the amount', () {
      expect(formatPrice(AppLocalizationsEn(), 120), 'EGP 120');
    });
    test('keeps piastres when present', () {
      expect(formatPrice(AppLocalizationsEn(), 12.5), 'EGP 12.5');
    });
  });

  group('sanitizeSearchTerm', () {
    test('removes PostgREST control characters', () {
      expect(sanitizeSearchTerm('كنافة),name_ar.eq.x'), 'كنافة name_ar.eq.x');
      expect(sanitizeSearchTerm('  100%  cake  '), '100 cake');
      expect(sanitizeSearchTerm(null), '');
    });
  });

  testWidgets('home offers swipe both ways, and featured opens the product', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(await testApp());
    await tester.pumpAndSettle();

    expect(find.text('عروض النهارده'), findsOneWidget);
    expect(find.text('دفّي شتاك'), findsOneWidget);

    // RTL: the next page comes in from the left, so swipe right to go forward.
    final carousel = find.byType(PageView);
    await tester.fling(carousel, const Offset(300, 0), 1000);
    await tester.pumpAndSettle();
    final pageView = tester.widget<PageView>(carousel);
    expect(pageView.controller!.page, 1);

    await tester.fling(carousel, const Offset(-300, 0), 1000);
    await tester.pumpAndSettle();
    expect(pageView.controller!.page, 0);

    await tapVisible(tester, find.text('تورتة شوكولاتة').last);
    expect(find.text('أضف للسلة'), findsOneWidget);
    expect(find.text('650 ج.م'), findsWidgets);
  });

  testWidgets('menu filters by category and shows an empty search state', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(await testApp());
    await tester.pumpAndSettle();
    await openTab(tester, 'المنيو');

    expect(find.text('بسبوسة'), findsOneWidget);
    expect(find.text('تورتة شوكولاتة'), findsOneWidget);

    await tapVisible(tester, find.widgetWithText(PillChip, 'تورت'));
    expect(find.text('بسبوسة'), findsNothing);
    expect(find.text('تورتة شوكولاتة'), findsOneWidget);

    await tapVisible(tester, find.widgetWithText(PillChip, 'الكل'));
    await tester.enterText(find.byType(TextField), 'مانجو');
    await tester.pump(searchDebounce);
    await tester.pumpAndSettle();
    expect(find.text('مالقيناش «مانجو»'), findsOneWidget);
  });

  testWidgets('product option and quantity update the total', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(await testApp());
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('بسبوسة').first);

    // Defaults to the first option (quarter kilo = 90).
    expect(find.text('ربع كيلو'), findsOneWidget);

    await tapVisible(tester, find.text('كيلو'));
    expect(find.text('360 ج.م'), findsWidgets); // option tile and total

    await tester.tap(find.byIcon(Icons.add_rounded));
    await tester.pumpAndSettle();
    expect(find.text('720 ج.م'), findsOneWidget); // 2 × 360
  });
}
