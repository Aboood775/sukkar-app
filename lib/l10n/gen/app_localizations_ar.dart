// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'سكّر';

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
  String get errorSignInDisabled => 'لازم تسجّل دخولك الأول عشان تبعت الطلب.';

  @override
  String get errorPlaceOrder => 'مقدرناش نبعت الطلب. جرّب تاني.';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'حساب جديد';

  @override
  String get createAccount => 'اعمل الحساب';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get authWelcome => 'أهلاً بيك في سكّر';

  @override
  String get authSubtitle => 'سجّل دخولك عشان تطلب وتتابع طلباتك لحظة بلحظة.';

  @override
  String get email => 'الإيميل';

  @override
  String get password => 'الباسورد';

  @override
  String get fullName => 'اسمك';

  @override
  String get phoneOptional => 'رقم الموبايل (اختياري)';

  @override
  String get phone => 'رقم الموبايل';

  @override
  String get showPassword => 'إظهار الباسورد';

  @override
  String get errorEmailInvalid => 'اكتب إيميل صحيح';

  @override
  String get errorPasswordShort => 'الباسورد لازم يكون 6 حروف على الأقل';

  @override
  String get errorNameRequired => 'اكتب اسمك';

  @override
  String get authErrorInvalidCredentials => 'الإيميل أو الباسورد مش مظبوط.';

  @override
  String get authErrorEmailNotConfirmed =>
      'لسه مأكدتش الإيميل. افتح اللينك اللي بعتناهولك.';

  @override
  String get authErrorEmailTaken =>
      'الإيميل ده عليه حساب بالفعل. سجّل دخول بيه.';

  @override
  String get authErrorWeakPassword => 'الباسورد ضعيف، جرّب واحد أطول.';

  @override
  String get authErrorInvalidEmail => 'الإيميل ده مش مقبول.';

  @override
  String get authErrorRateLimited =>
      'محاولات كتير ورا بعض. استنى شوية وجرّب تاني.';

  @override
  String get confirmEmailTitle => 'أكّد إيميلك';

  @override
  String confirmEmailBody(String email) {
    return 'بعتنالك لينك على $email. افتحه من الموبايل ده وهترجع للأبلكيشن متسجّل على طول.';
  }

  @override
  String get resendLink => 'ابعت اللينك تاني';

  @override
  String get linkResent => 'بعتنا اللينك تاني';

  @override
  String get haveAccountSignIn => 'أكدت؟ سجّل دخول';

  @override
  String get myInfo => 'بياناتي';

  @override
  String get defaultAddress => 'عنوان التوصيل الأساسي';

  @override
  String get save => 'حفظ';

  @override
  String get saved => 'اتحفظ';

  @override
  String get settings => 'الإعدادات';

  @override
  String get signOutConfirm => 'متأكد إنك عايز تخرج؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get noOrdersTitle => 'لسه مطلبتش حاجة';

  @override
  String get noOrdersBody => 'أول طلب ليك هيظهر هنا وتقدر تتابعه لحظة بلحظة.';

  @override
  String orderTitle(String code) {
    return 'طلب #$code';
  }

  @override
  String get trackOrder => 'تابع طلبك';

  @override
  String get liveTracking => 'تتبع لايف';

  @override
  String get statusPending => 'استلمنا طلبك';

  @override
  String get statusPreparing => 'بيتحضّر';

  @override
  String get statusOnTheWay => 'في الطريق';

  @override
  String get statusReady => 'جاهز للاستلام';

  @override
  String get statusDelivered => 'وصل';

  @override
  String get statusPickedUp => 'اتسلّم';

  @override
  String get statusCancelled => 'اتلغى';

  @override
  String get statusPendingBody => 'الفرع هيأكد طلبك خلال دقايق.';

  @override
  String get statusPreparingBody => 'الحلواني بيجهّز طلبك دلوقتي.';

  @override
  String get statusOnTheWayBody => 'الطيار خرج بطلبك وفي الطريق ليك.';

  @override
  String get statusReadyBody => 'طلبك مستنيك في الفرع.';

  @override
  String get statusDeliveredBody => 'بالهنا والشفا!';

  @override
  String get statusCancelledBody => 'الطلب ده اتلغى. لو عندك سؤال كلّم الفرع.';

  @override
  String get orderedAt => 'وقت الطلب';

  @override
  String get items => 'المنتجات';

  @override
  String moreItems(int count) {
    return '+$count';
  }

  @override
  String get myOrders => 'طلباتي';

  @override
  String get branchesTitle => 'فروعنا';

  @override
  String get nearestToYou => 'الأقرب ليك';

  @override
  String distanceKm(String km) {
    return '$km كم';
  }

  @override
  String get locateMe => 'حدد مكاني';

  @override
  String get callBranch => 'اتصل';

  @override
  String get directions => 'الاتجاهات';

  @override
  String get orderFromBranch => 'اطلب من الفرع ده';

  @override
  String get pickThisBranch => 'اختار الفرع ده';

  @override
  String get openNow => 'مفتوح دلوقتي';

  @override
  String get closedNow => 'مقفول دلوقتي';

  @override
  String get openingHours => 'مواعيد الشغل';

  @override
  String get locationOff => 'اللوكيشن مقفول. افتحه عشان نعرفلك أقرب فرع.';

  @override
  String get locationDenied => 'محتاجين إذن اللوكيشن عشان نعرفلك أقرب فرع.';

  @override
  String get locationUnavailable => 'مقدرناش نحدد مكانك دلوقتي.';

  @override
  String get openSettings => 'افتح الإعدادات';

  @override
  String get chooseOnMap => 'اختار من الخريطة';

  @override
  String get couldNotOpen => 'مقدرناش نفتح التطبيق ده على الموبايل.';

  @override
  String get branchesNearYou => 'فروعنا';

  @override
  String branchesCountLabel(int count) {
    return '$count فروع · شوفهم على الخريطة';
  }

  @override
  String get assistantTitle => 'مساعد سكّر';

  @override
  String get assistantSubtitle =>
      'قولّي نفسك في إيه، وأنا أختارلك وأضيفلك في السلة.';

  @override
  String get assistantPrompt1 => 'عايز تورتة عيد ميلاد شوكولاتة';

  @override
  String get assistantPrompt2 => 'إيه أحلى حاجة شرقي عندكم؟';

  @override
  String get assistantPrompt3 => 'معايا 300 جنيه، أجيب إيه؟';

  @override
  String get assistantPrompt4 => 'فين أقرب فرع ليا؟';

  @override
  String get assistantPrompt5 => 'إيه العروض النهارده؟';

  @override
  String get assistantInputHint => 'اكتب طلبك…';

  @override
  String get send => 'ابعت';

  @override
  String get assistantTyping => 'بيكتب…';

  @override
  String actionAdded(String item) {
    return 'اتضاف: $item';
  }

  @override
  String actionUndone(String item) {
    return 'اتشال: $item';
  }

  @override
  String get undo => 'تراجع';

  @override
  String get newChat => 'محادثة جديدة';

  @override
  String get assistantNotConfigured => 'المساعد لسه مش متفعّل. جرّب كمان شوية.';

  @override
  String get assistantBusy => 'المساعد عليه ضغط دلوقتي. جرّب كمان دقيقة.';

  @override
  String get assistantError => 'حصلت مشكلة ومقدرتش أرد. جرّب تاني.';

  @override
  String get assistantEmptyReply =>
      'مقدرتش ألاقي رد مناسب. جرّب تقولها بشكل تاني.';

  @override
  String get assistantDisclaimer =>
      'المساعد ممكن يغلط، راجع السلة قبل ما تطلب.';

  @override
  String get recommendedTitle => 'مقترح ليك';

  @override
  String recommendedFor(String occasion) {
    return 'على ذوقك · $occasion';
  }

  @override
  String get holdToTalk => 'اضغط على المايك وكمّل ضاغط وإنت بتتكلم';

  @override
  String get listening => 'بسمعك… سيب الزرار لما تخلص';

  @override
  String get voiceTooltip => 'اتكلم';

  @override
  String get voiceUnavailable => 'التعرّف على الكلام مش متاح على الموبايل ده.';

  @override
  String get voiceNoPermission => 'محتاجين إذن المايك عشان نسمعك.';

  @override
  String get voiceNothingHeard => 'مسمعتش حاجة، جرّب تاني.';

  @override
  String get freshDaily => 'طازة كل يوم';

  @override
  String get deliveryOrPickup => 'توصيل أو استلام';

  @override
  String get cashPayment => 'الدفع كاش';

  @override
  String get aboutApp => 'عن سكّر';

  @override
  String get aboutTagline =>
      'حلويات مصرية بطعم زمان، تطلبها من الموبايل في ثواني.';

  @override
  String appVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get aboutFeatures => 'في سكّر تقدر';

  @override
  String get featureMenu => 'تتصفح المنيو كله بالصور والأسعار';

  @override
  String get featureAssistant => 'تطلب من مساعد سكّر بالمصري، كتابة أو بصوتك';

  @override
  String get featureTracking => 'تتابع طلبك لحظة بلحظة';

  @override
  String get featureBranches => 'تلاقي أقرب فرع ليك على الخريطة';

  @override
  String get featureRecommendations =>
      'تشوف اقتراحات على ذوقك وعلى حسب المناسبة';

  @override
  String get credits => 'شكر وتقدير';

  @override
  String get creditPhotos => 'الصور من Unsplash';

  @override
  String get creditMaps => 'الخرائط © OpenStreetMap';

  @override
  String get creditAi => 'المساعد شغال بـ Google Gemini';

  @override
  String get madeInEgypt => 'معمول بحب في مصر';

  @override
  String get payByCard => 'بطاقة بنكية';

  @override
  String get cardSoon => 'قريباً';

  @override
  String get cardSoonMessage => 'الدفع بالبطاقة جاي قريب. دلوقتي الدفع كاش.';

  @override
  String get quickOffers => 'إيه العروض النهارده؟';

  @override
  String get quickCheaper => 'عندك حاجة أرخص؟';

  @override
  String get quickNearestBranch => 'فين أقرب فرع ليا؟';
}
