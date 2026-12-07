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
  String get later => 'بعدين';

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
}
