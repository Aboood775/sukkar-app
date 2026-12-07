// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'العبد';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navMenu => 'المنيو';

  @override
  String get navAssistant => 'المساعد';

  @override
  String get navOrders => 'طلباتي';

  @override
  String get navProfile => 'حسابي';

  @override
  String get comingSoonTitle => 'قريباً';

  @override
  String get comingSoonBody => 'بنجهز الجزء ده، استنى التحديث الجاي.';

  @override
  String get language => 'اللغة';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get conceptNote => 'تطبيق تجريبي غير رسمي';

  @override
  String priceAmount(String amount) {
    return '$amount ج.م';
  }

  @override
  String priceFrom(String price) {
    return 'من $price';
  }

  @override
  String get homeGreeting => 'أهلاً بيك 👋';

  @override
  String get homeHeadline => 'عايز تحلّي بإيه النهارده؟';

  @override
  String get searchHint => 'دوّر على كنافة، تورتة، جاتوه…';

  @override
  String get categoriesTitle => 'الأقسام';

  @override
  String get seeAll => 'شوف الكل';

  @override
  String get featuredTitle => 'الأكثر طلباً';

  @override
  String get allCategories => 'الكل';

  @override
  String get orderNow => 'اطلب دلوقتي';

  @override
  String get offerProductsTitle => 'منتجات العرض';

  @override
  String get chooseOption => 'اختار الحجم';

  @override
  String get priceChangesWithOption => 'السعر بيتغير حسب الاختيار';

  @override
  String get quantity => 'الكمية';

  @override
  String get addToCart => 'أضف للسلة';

  @override
  String get addedToCartSoon => 'السلة جاية في التحديث الجاي';

  @override
  String get unavailable => 'مش متاح دلوقتي';

  @override
  String get errorTitle => 'حصلت مشكلة';

  @override
  String get errorNetwork => 'اتأكد من الإنترنت وجرّب تاني.';

  @override
  String get errorGeneric => 'حاجة غلط حصلت، جرّب تاني بعد شوية.';

  @override
  String get retry => 'جرّب تاني';

  @override
  String get emptyProductsTitle => 'مفيش منتجات';

  @override
  String get emptyProductsBody => 'مالقيناش حاجة هنا، جرّب قسم تاني.';

  @override
  String emptySearchTitle(String query) {
    return 'مالقيناش «$query»';
  }

  @override
  String get emptySearchBody => 'جرّب كلمة تانية، أو دوّر بالإنجليزي.';

  @override
  String get productNotFound => 'المنتج ده مش موجود';

  @override
  String get backToMenu => 'رجوع للمنيو';

  @override
  String get greetingMorning => 'صباح الفل';

  @override
  String get greetingEvening => 'مساء الفل';

  @override
  String get deliveryChipTitle => 'اختار عنوان التوصيل';

  @override
  String get deliveryAvailable => 'التوصيل متاح';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get todayOffers => 'عروض النهارده';

  @override
  String offerUntil(String date) {
    return 'لحد $date';
  }

  @override
  String get orderItNow => 'اطلبها دلوقتي';

  @override
  String get offerTag => 'عرض';

  @override
  String get back => 'رجوع';

  @override
  String get appearance => 'المظهر';

  @override
  String get themeSystem => 'زي الموبايل';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'غامق';

  @override
  String get cart => 'السلة';

  @override
  String cartItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count منتج',
      few: '$count منتجات',
      two: 'منتجين',
      one: 'منتج واحد',
    );
    return '$_temp0';
  }

  @override
  String get viewCart => 'عرض السلة';

  @override
  String get addedToCart => 'اتضاف للسلة';

  @override
  String get emptyCartTitle => 'السلة فاضية';

  @override
  String get emptyCartBody => 'ضيف حاجة حلوة من المنيو.';

  @override
  String get goToMenu => 'روح للمنيو';

  @override
  String get clearCart => 'فضّي السلة';

  @override
  String get remove => 'شيل';

  @override
  String get subtotal => 'المجموع';

  @override
  String get deliveryFee => 'التوصيل';

  @override
  String get deliveryFeeLater => 'بيتحدد في الخطوة الجاية';

  @override
  String get free => 'مجاناً';

  @override
  String get total => 'الإجمالي';

  @override
  String get continueToCheckout => 'كمّل الطلب';

  @override
  String get checkout => 'إتمام الطلب';

  @override
  String get orderTypeDelivery => 'توصيل';

  @override
  String get orderTypePickup => 'استلام من الفرع';

  @override
  String get branch => 'الفرع';

  @override
  String get chooseBranch => 'اختار الفرع';

  @override
  String get deliveryAddress => 'عنوان التوصيل';

  @override
  String get addressHint => 'الشارع، العمارة، الدور، الشقة';

  @override
  String get addressRequired => 'اكتب عنوان التوصيل';

  @override
  String get branchRequired => 'اختار الفرع';

  @override
  String get notes => 'ملاحظات (اختياري)';

  @override
  String get notesHint => 'مثلاً الاسم اللي يتكتب على التورتة';

  @override
  String get payment => 'الدفع';

  @override
  String get cashOnDelivery => 'كاش عند الاستلام';

  @override
  String get cashAtPickup => 'كاش في الفرع';

  @override
  String get reviewOrder => 'راجع الطلب';

  @override
  String get confirmYourOrder => 'أكّد طلبك';

  @override
  String orderSummaryTitle(String count, String address) {
    return '$count لـ $address';
  }

  @override
  String orderSummaryPickupTitle(String count, String branch) {
    return '$count هتستلمهم من $branch';
  }

  @override
  String get orderDetails => 'تفاصيل الطلب';

  @override
  String get confirmOrder => 'أكّد الطلب';

  @override
  String get editCart => 'عدّل السلة';

  @override
  String get placingOrder => 'بنبعت طلبك…';

  @override
  String get orderPlacedTitle => 'طلبك وصل!';

  @override
  String orderPlacedBody(String branch) {
    return '$branch بدأ يحضّر طلبك.';
  }

  @override
  String get orderNumber => 'رقم الطلب';

  @override
  String get backToHome => 'رجوع للرئيسية';

  @override
  String get pricesUpdatedNote => 'الأسعار بتتأكد من الفرع لما تبعت الطلب.';

  @override
  String get errorItemUnavailable =>
      'فيه منتج في السلة مبقاش متاح. راجع السلة وجرّب تاني.';

  @override
  String get errorSignInDisabled =>
      'مقدرناش نفتح جلسة عشان نبعت الطلب. جرّب تاني كمان شوية.';

  @override
  String get errorPlaceOrder => 'مقدرناش نبعت الطلب. جرّب تاني.';
}
