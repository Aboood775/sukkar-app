import 'package:elabd_concept/features/branches/domain/geo.dart';
import 'package:elabd_concept/features/checkout/presentation/checkout_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import 'fakes.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  group('geo', () {
    test('distance Cairo → Zagazig is about 70 km', () {
      final km = distanceKm(const LatLng(30.0478, 31.2389), const LatLng(30.58, 31.50));
      expect(km, closeTo(64, 6));
    });

    test('nearest first once the location is known', () {
      final sorted = sortByDistance([downtown, zagazig], const LatLng(30.59, 31.5));
      expect(sorted.first.branch.id, 'b-zagazig');
      expect(sortByDistance([downtown, zagazig], null).first.km, isNull);
    });

    test('opening hours past midnight', () {
      expect(downtown.isOpenAt(DateTime(2026, 12, 7, 23, 30)), isTrue);
      expect(downtown.isOpenAt(DateTime(2026, 12, 7, 0, 30)), isTrue);
      expect(downtown.isOpenAt(DateTime(2026, 12, 7, 4)), isFalse);
      expect(zagazig.isOpenAt(DateTime(2026, 12, 7, 12)), isNull);
    });
  });

  testWidgets('map lists the nearest branch first; order from it', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(await testApp());
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('فروعنا'));
    expect(find.text('الأقرب ليك'), findsOneWidget);
    expect(find.text('فرع الزقازيق'), findsWidgets);

    await tester.tap(find.text('الأقرب ليك'));
    await tester.pumpAndSettle();
    expect(find.text('اتصل'), findsNothing); // Zagazig has no phone in the fakes
    expect(find.text('الاتجاهات'), findsOneWidget);

    await tapVisible(tester, find.text('اطلب من الفرع ده'));
    final container = ProviderScope.containerOf(tester.element(find.byType(Scaffold).first));
    expect(container.read(checkoutFormProvider).branchId, 'b-zagazig');
    expect(find.text('المنيو'), findsWidgets);
  });

  testWidgets('location off: explains and offers settings', (tester) async {
    usePhoneSize(tester);
    final location = FakeLocationRepository(failure: LocationFailure.serviceDisabled);
    await tester.pumpWidget(await testApp(location: location));
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('فروعنا'));
    expect(find.text('اللوكيشن مقفول. افتحه عشان نعرفلك أقرب فرع.'), findsOneWidget);
    await tester.tap(find.text('افتح الإعدادات'));
    await tester.pumpAndSettle();
    expect(location.openedSettingsFor, LocationFailure.serviceDisabled);
    // Branches still show, just not sorted by distance.
    expect(find.text('الأقرب ليك'), findsNothing);
    expect(find.text('فرع وسط البلد'), findsWidgets);
  });
}
