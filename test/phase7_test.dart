import 'package:elabd_concept/features/ai_assistant/data/speech_input.dart';
import 'package:elabd_concept/features/recommendations/domain/recommendation.dart';
import 'package:flutter/gestures.dart' show kLongPressTimeout;
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  test('recommendations survive a JSON round trip (day cache)', () {
    const picks = Recommendations(
      occasionAr: 'رمضان كريم',
      occasionEn: 'Ramadan Kareem',
      items: [Recommendation(productId: 'p1', reasonAr: 'عشان بتحب الكنافة', reasonEn: 'You love konafa')],
    );
    final back = Recommendations.fromJson(picks.toJson().cast());
    expect(back.occasionAr, 'رمضان كريم');
    expect(back.items.single.reasonAr, 'عشان بتحب الكنافة');
  });

  testWidgets('Home shows "picked for you" with reasons, cached for the day', (tester) async {
    usePhoneSize(tester);
    final recs = FakeRecommendationsRepository();
    await tester.pumpWidget(await testApp(recommendations: recs));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('مقترح ليك'), 200, scrollable: find.byType(Scrollable).first);
    expect(find.text('على ذوقك · دفا الشتا'), findsOneWidget);
    expect(find.text('عشان بتحب الشوكولاتة'), findsOneWidget);
    expect(find.text('مناسبة لدفا الشتا'), findsOneWidget);
    expect(recs.calls, 1);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('recommendations_v1'), contains('p-cake'));
  });

  testWidgets('a failing recommendations call just hides the row', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(await testApp(recommendations: FakeRecommendationsRepository(fail: true)));
    await tester.pumpAndSettle();
    expect(find.text('مقترح ليك'), findsNothing);
    expect(find.text('الأكثر طلباً'), findsWidgets);
  });

  testWidgets('hold the mic, speak, let go → the words are sent', (tester) async {
    usePhoneSize(tester);
    final speech = FakeSpeechInput(words: 'عايز كنافة');
    final assistant = FakeAssistantRepository();
    await tester.pumpWidget(await testApp(speech: speech, assistant: assistant));
    await tester.pumpAndSettle();
    await openTab(tester, 'المساعد');

    // A short tap explains how it works.
    await tester.tap(find.bySemanticsLabel('اتكلم'));
    await tester.pump();
    expect(find.text('اضغط على المايك وكمّل ضاغط وإنت بتتكلم'), findsOneWidget);
    ScaffoldMessenger.of(tester.element(find.byIcon(Icons.mic_rounded))).removeCurrentSnackBar();
    await tester.pumpAndSettle();

    final gesture = await tester.startGesture(tester.getCenter(find.byIcon(Icons.mic_rounded)));
    await tester.pump(kLongPressTimeout + const Duration(milliseconds: 50));
    await tester.pump();
    expect(find.text('عايز كنافة'), findsOneWidget); // live transcript
    await gesture.up();
    await tester.pumpAndSettle();

    expect(speech.languageCode, 'ar');
    expect(assistant.sent.single.single.text, 'عايز كنافة');
  });

  testWidgets('no mic permission → friendly message', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(await testApp(speech: FakeSpeechInput(failure: SpeechFailure.noPermission)));
    await tester.pumpAndSettle();
    await openTab(tester, 'المساعد');

    await tester.longPress(find.byIcon(Icons.mic_rounded));
    await tester.pump();
    expect(find.text('محتاجين إذن المايك عشان نسمعك.'), findsOneWidget);
  });
}
