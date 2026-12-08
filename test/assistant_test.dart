import 'package:elabd_concept/features/ai_assistant/data/supabase_assistant_repository.dart';
import 'package:elabd_concept/features/ai_assistant/domain/assistant.dart';
import 'package:elabd_concept/features/cart/presentation/cart_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'fakes.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  test('parses the Edge Function reply', () {
    final reply = SupabaseAssistantRepository.parseReply({
      'text': ' أهلاً ',
      'actions': [
        {
          'type': 'add',
          'product_id': 'p1',
          'option_id': null,
          'qty': 2,
          'name_ar': 'كنافة',
          'name_en': 'Konafa',
          'unit_price': 110,
        },
      ],
      'products': [
        {'id': 'p1', 'name_ar': 'كنافة', 'name_en': 'Konafa', 'price': 110, 'image_url': null},
      ],
    });
    expect(reply.text, 'أهلاً');
    expect(reply.actions.single.line.quantity, 2);
    expect(reply.actions.single.line.lineTotal, 220);
    expect(reply.products.single.price, 110);
  });

  ProviderContainer containerOf(WidgetTester tester) =>
      ProviderScope.containerOf(tester.element(find.byType(Scaffold).first));

  testWidgets('starter prompt → reply with card; cart action can be undone', (tester) async {
    usePhoneSize(tester);
    final assistant = FakeAssistantRepository();
    await tester.pumpWidget(await testApp(assistant: assistant));
    await tester.pumpAndSettle();

    await openTab(tester, 'المساعد');
    expect(find.text('مساعد سكّر'), findsWidgets);
    await tapVisible(tester, find.text('إيه أحلى حاجة شرقي عندكم؟'));

    expect(assistant.sent.single.single.text, 'إيه أحلى حاجة شرقي عندكم؟');
    expect(find.text('ضفتلك نص كيلو بسبوسة.'), findsOneWidget);
    expect(find.text('اتضاف: بسبوسة - نص كيلو × 1'), findsOneWidget);
    expect(containerOf(tester).read(cartCountProvider), 1);

    await tapVisible(tester, find.text('تراجع'));
    expect(find.text('اتشال: بسبوسة - نص كيلو × 1'), findsOneWidget);
    expect(containerOf(tester).read(cartProvider), isEmpty);

    // A follow-up is one tap away.
    await tapVisible(tester, find.text('إيه العروض النهارده؟'));
    expect(assistant.sent.last.last.text, 'إيه العروض النهارده؟');

    // The next question carries what happened to the cart.
    await tester.enterText(find.byType(TextField), 'شكراً');
    await tester.pump();
    await tester.tap(find.byTooltip('ابعت'));
    await tester.pumpAndSettle();
    expect(assistant.sent.last[1].text, contains('removed by customer'));
    expect(assistant.sent, hasLength(3));
  });

  testWidgets('busy assistant shows a friendly error and retries', (tester) async {
    usePhoneSize(tester);
    final assistant = FakeAssistantRepository(failure: AssistantFailure.rateLimited);
    await tester.pumpWidget(await testApp(assistant: assistant));
    await tester.pumpAndSettle();

    await openTab(tester, 'المساعد');
    await tester.enterText(find.byType(TextField), 'عايز كنافة');
    await tester.pump();
    await tester.tap(find.byTooltip('ابعت'));
    await tester.pumpAndSettle();
    expect(find.text('المساعد عليه ضغط دلوقتي. جرّب كمان دقيقة.'), findsOneWidget);

    await tapVisible(tester, find.text('جرّب تاني'));
    expect(find.text('ضفتلك نص كيلو بسبوسة.'), findsOneWidget);
    expect(assistant.sent, hasLength(2));
  });
}
