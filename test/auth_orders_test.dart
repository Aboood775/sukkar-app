import 'package:elabd_concept/core/widgets/pill_button.dart';
import 'package:elabd_concept/features/orders/domain/order.dart';
import 'package:elabd_concept/features/splash/presentation/splash_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'fakes.dart';

void main() {
  setUpAll(() => GoogleFonts.config.allowRuntimeFetching = false);

  testWidgets('launch shows the animated logo, then sign in', (tester) async {
    usePhoneSize(tester);
    await tester.pumpWidget(await testApp(auth: FakeAuthRepository()));
    await tester.pump();
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.text('أهلاً بيك في سكّر'), findsNothing);

    await tester.pump(SplashScreen.duration);
    await tester.pumpAndSettle();
    expect(find.byType(SplashScreen), findsNothing);
    expect(find.text('أهلاً بيك في سكّر'), findsOneWidget);
  });

  testWidgets('signed out: the app opens on sign in, then lands on Home', (tester) async {
    usePhoneSize(tester);
    final auth = FakeAuthRepository();
    await tester.pumpWidget(await testApp(auth: auth));
    await tester.pumpAndSettle();

    expect(find.text('أهلاً بيك في سكّر'), findsOneWidget);
    expect(find.byTooltip('الرئيسية'), findsNothing);

    // Validation before calling the server.
    await tapVisible(tester, find.widgetWithText(PillButton, 'تسجيل الدخول'));
    expect(find.text('اكتب إيميل صحيح'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'mona@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'wrong-pass');
    await tapVisible(tester, find.widgetWithText(PillButton, 'تسجيل الدخول'));
    expect(find.text('الإيميل أو الباسورد مش مظبوط.'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tapVisible(tester, find.widgetWithText(PillButton, 'تسجيل الدخول'));

    expect(find.text('أهلاً بيك في سكّر'), findsNothing);
    expect(find.text('بسبوسة'), findsWidgets);
  });

  testWidgets('sign up with email confirmation shows the check-your-email state', (tester) async {
    usePhoneSize(tester);
    final auth = FakeAuthRepository(confirmEmail: true);
    await tester.pumpWidget(await testApp(auth: auth));
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('حساب جديد'));
    await tester.enterText(find.byType(TextField).at(0), 'منى أحمد');
    await tester.enterText(find.byType(TextField).at(1), 'mona@example.com');
    await tester.enterText(find.byType(TextField).at(2), 'password');
    await tapVisible(tester, find.text('اعمل الحساب'));

    expect(find.text('أكّد إيميلك'), findsOneWidget);
    expect(find.textContaining('mona@example.com'), findsOneWidget);
    expect(auth.lastSignUpName, 'منى أحمد');
  });

  testWidgets('orders list and details follow realtime status changes', (tester) async {
    usePhoneSize(tester);
    final orders = FakeOrdersRepository();
    await tester.pumpWidget(await testApp(orders: orders));
    await tester.pumpAndSettle();

    await openTab(tester, 'طلباتي');
    expect(find.text('#B7C1'), findsOneWidget);
    expect(find.text('استلمنا طلبك'), findsOneWidget);

    // Staff moves the order on; the list updates without a refresh.
    orders.push(orders.orders.single.id, OrderStatus.preparing);
    await tester.pumpAndSettle();
    expect(find.text('بيتحضّر'), findsOneWidget);

    await tapVisible(tester, find.text('#B7C1'));
    expect(find.text('طلب #B7C1'), findsOneWidget);
    expect(find.text('الحلواني بيجهّز طلبك دلوقتي.'), findsOneWidget);
    expect(find.text('720 ج.م'), findsWidgets);

    orders.push(orders.orders.single.id, OrderStatus.onTheWay);
    await tester.pumpAndSettle();
    expect(find.text('الطيار خرج بطلبك وفي الطريق ليك.'), findsOneWidget);
  });

  testWidgets('profile saves details; signing out goes back to sign in', (tester) async {
    usePhoneSize(tester);
    final profile = FakeProfileRepository();
    await tester.pumpWidget(await testApp(profile: profile));
    await tester.pumpAndSettle();

    await openTab(tester, 'حسابي');
    expect(find.text('mona@example.com'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(1), '01012345678');
    await tapVisible(tester, find.text('حفظ'));
    expect(profile.stored?.phone, '01012345678');

    await tapVisible(tester, find.text('تسجيل الخروج'));
    await tapVisible(tester, find.text('تسجيل الخروج').last);
    expect(find.text('أهلاً بيك في سكّر'), findsOneWidget);
  });
}
