import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// App name shown in the title bar and launcher
  ///
  /// In ar, this message translates to:
  /// **'سكّر'**
  String get appTitle;

  /// Bottom nav label: home tab
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// Bottom nav label: menu tab
  ///
  /// In ar, this message translates to:
  /// **'المنيو'**
  String get navMenu;

  /// Bottom nav label: AI assistant tab
  ///
  /// In ar, this message translates to:
  /// **'المساعد'**
  String get navAssistant;

  /// Bottom nav label: orders tab
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get navOrders;

  /// Bottom nav label: profile tab
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get navProfile;

  /// Placeholder screen title for features not built yet
  ///
  /// In ar, this message translates to:
  /// **'قريباً'**
  String get comingSoonTitle;

  /// Placeholder screen body for features not built yet
  ///
  /// In ar, this message translates to:
  /// **'بنجهز الجزء ده، استنى التحديث الجاي.'**
  String get comingSoonBody;

  /// Settings label for app language
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get language;

  /// Arabic language option
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// English language option
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Price in Egyptian pounds
  ///
  /// In ar, this message translates to:
  /// **'{amount} ج.م'**
  String priceAmount(String amount);

  /// Starting price for products with several sizes
  ///
  /// In ar, this message translates to:
  /// **'من {price}'**
  String priceFrom(String price);

  /// Small greeting above the home headline
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بيك 👋'**
  String get homeGreeting;

  /// Home screen headline
  ///
  /// In ar, this message translates to:
  /// **'عايز تحلّي بإيه النهارده؟'**
  String get homeHeadline;

  /// Search field hint
  ///
  /// In ar, this message translates to:
  /// **'دوّر على كنافة، تورتة، جاتوه…'**
  String get searchHint;

  /// Section title for categories
  ///
  /// In ar, this message translates to:
  /// **'الأقسام'**
  String get categoriesTitle;

  /// Link to see the full list
  ///
  /// In ar, this message translates to:
  /// **'شوف الكل'**
  String get seeAll;

  /// Section title for featured products
  ///
  /// In ar, this message translates to:
  /// **'الأكثر طلباً'**
  String get featuredTitle;

  /// Chip that shows products from all categories
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get allCategories;

  /// Call to action on offer banners
  ///
  /// In ar, this message translates to:
  /// **'اطلب دلوقتي'**
  String get orderNow;

  /// Title for the list of products in an offer
  ///
  /// In ar, this message translates to:
  /// **'منتجات العرض'**
  String get offerProductsTitle;

  /// Label above product size/weight options
  ///
  /// In ar, this message translates to:
  /// **'اختار الحجم'**
  String get chooseOption;

  /// Hint next to the options label
  ///
  /// In ar, this message translates to:
  /// **'السعر بيتغير حسب الاختيار'**
  String get priceChangesWithOption;

  /// Quantity label
  ///
  /// In ar, this message translates to:
  /// **'الكمية'**
  String get quantity;

  /// Add to cart button
  ///
  /// In ar, this message translates to:
  /// **'أضف للسلة'**
  String get addToCart;

  /// Temporary message until the cart is built
  ///
  /// In ar, this message translates to:
  /// **'السلة جاية في التحديث الجاي'**
  String get addedToCartSoon;

  /// Product is not available
  ///
  /// In ar, this message translates to:
  /// **'مش متاح دلوقتي'**
  String get unavailable;

  /// Generic error title
  ///
  /// In ar, this message translates to:
  /// **'حصلت مشكلة'**
  String get errorTitle;

  /// Network error message
  ///
  /// In ar, this message translates to:
  /// **'اتأكد من الإنترنت وجرّب تاني.'**
  String get errorNetwork;

  /// Generic error message
  ///
  /// In ar, this message translates to:
  /// **'حاجة غلط حصلت، جرّب تاني بعد شوية.'**
  String get errorGeneric;

  /// Retry button
  ///
  /// In ar, this message translates to:
  /// **'جرّب تاني'**
  String get retry;

  /// Empty state title for product lists
  ///
  /// In ar, this message translates to:
  /// **'مفيش منتجات'**
  String get emptyProductsTitle;

  /// Empty state body for product lists
  ///
  /// In ar, this message translates to:
  /// **'مالقيناش حاجة هنا، جرّب قسم تاني.'**
  String get emptyProductsBody;

  /// Empty state title for a search with no results
  ///
  /// In ar, this message translates to:
  /// **'مالقيناش «{query}»'**
  String emptySearchTitle(String query);

  /// Empty state body for a search with no results
  ///
  /// In ar, this message translates to:
  /// **'جرّب كلمة تانية، أو دوّر بالإنجليزي.'**
  String get emptySearchBody;

  /// Shown when a product id does not exist
  ///
  /// In ar, this message translates to:
  /// **'المنتج ده مش موجود'**
  String get productNotFound;

  /// Button back to the menu
  ///
  /// In ar, this message translates to:
  /// **'رجوع للمنيو'**
  String get backToMenu;

  /// Home greeting before noon
  ///
  /// In ar, this message translates to:
  /// **'صباح الفل'**
  String get greetingMorning;

  /// Home greeting after noon
  ///
  /// In ar, this message translates to:
  /// **'مساء الفل'**
  String get greetingEvening;

  /// Header chip title until the user sets an address
  ///
  /// In ar, this message translates to:
  /// **'اختار عنوان التوصيل'**
  String get deliveryChipTitle;

  /// Status under the delivery chip
  ///
  /// In ar, this message translates to:
  /// **'التوصيل متاح'**
  String get deliveryAvailable;

  /// Notifications button tooltip
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notifications;

  /// Home section title for active offers
  ///
  /// In ar, this message translates to:
  /// **'عروض النهارده'**
  String get todayOffers;

  /// Offer end date
  ///
  /// In ar, this message translates to:
  /// **'لحد {date}'**
  String offerUntil(String date);

  /// Open an offer from its card
  ///
  /// In ar, this message translates to:
  /// **'اطلبها دلوقتي'**
  String get orderItNow;

  /// Tag label on offer cards
  ///
  /// In ar, this message translates to:
  /// **'عرض'**
  String get offerTag;

  /// Back button tooltip
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get back;

  /// Settings label for light/dark theme
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get appearance;

  /// Follow the phone's light/dark setting
  ///
  /// In ar, this message translates to:
  /// **'زي الموبايل'**
  String get themeSystem;

  /// Light theme option
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get themeLight;

  /// Dark theme option
  ///
  /// In ar, this message translates to:
  /// **'غامق'**
  String get themeDark;

  /// Cart screen title and button tooltip
  ///
  /// In ar, this message translates to:
  /// **'السلة'**
  String get cart;

  /// Number of items in the cart
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{منتج واحد} =2{منتجين} few{{count} منتجات} other{{count} منتج}}'**
  String cartItemsCount(int count);

  /// Floating cart bar action
  ///
  /// In ar, this message translates to:
  /// **'عرض السلة'**
  String get viewCart;

  /// Snackbar after adding to cart
  ///
  /// In ar, this message translates to:
  /// **'اتضاف للسلة'**
  String get addedToCart;

  /// Empty cart title
  ///
  /// In ar, this message translates to:
  /// **'السلة فاضية'**
  String get emptyCartTitle;

  /// Empty cart body
  ///
  /// In ar, this message translates to:
  /// **'ضيف حاجة حلوة من المنيو.'**
  String get emptyCartBody;

  /// Button to open the menu
  ///
  /// In ar, this message translates to:
  /// **'روح للمنيو'**
  String get goToMenu;

  /// Remove everything from the cart
  ///
  /// In ar, this message translates to:
  /// **'فضّي السلة'**
  String get clearCart;

  /// Remove one cart line
  ///
  /// In ar, this message translates to:
  /// **'شيل'**
  String get remove;

  /// Cart subtotal label
  ///
  /// In ar, this message translates to:
  /// **'المجموع'**
  String get subtotal;

  /// Delivery fee label
  ///
  /// In ar, this message translates to:
  /// **'التوصيل'**
  String get deliveryFee;

  /// Delivery fee shown on the cart before checkout
  ///
  /// In ar, this message translates to:
  /// **'بيتحدد في الخطوة الجاية'**
  String get deliveryFeeLater;

  /// Free delivery
  ///
  /// In ar, this message translates to:
  /// **'مجاناً'**
  String get free;

  /// Order total label
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get total;

  /// Cart button to go to checkout
  ///
  /// In ar, this message translates to:
  /// **'كمّل الطلب'**
  String get continueToCheckout;

  /// Checkout screen title
  ///
  /// In ar, this message translates to:
  /// **'إتمام الطلب'**
  String get checkout;

  /// Delivery order type
  ///
  /// In ar, this message translates to:
  /// **'توصيل'**
  String get orderTypeDelivery;

  /// Pickup order type
  ///
  /// In ar, this message translates to:
  /// **'استلام من الفرع'**
  String get orderTypePickup;

  /// Branch section label
  ///
  /// In ar, this message translates to:
  /// **'الفرع'**
  String get branch;

  /// Branch picker title / placeholder
  ///
  /// In ar, this message translates to:
  /// **'اختار الفرع'**
  String get chooseBranch;

  /// Delivery address label
  ///
  /// In ar, this message translates to:
  /// **'عنوان التوصيل'**
  String get deliveryAddress;

  /// Delivery address hint
  ///
  /// In ar, this message translates to:
  /// **'الشارع، العمارة، الدور، الشقة'**
  String get addressHint;

  /// Validation: address missing
  ///
  /// In ar, this message translates to:
  /// **'اكتب عنوان التوصيل'**
  String get addressRequired;

  /// Validation: branch missing
  ///
  /// In ar, this message translates to:
  /// **'اختار الفرع'**
  String get branchRequired;

  /// Order notes label
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات (اختياري)'**
  String get notes;

  /// Order notes hint
  ///
  /// In ar, this message translates to:
  /// **'مثلاً الاسم اللي يتكتب على التورتة'**
  String get notesHint;

  /// Payment section label
  ///
  /// In ar, this message translates to:
  /// **'الدفع'**
  String get payment;

  /// Cash payment for delivery
  ///
  /// In ar, this message translates to:
  /// **'كاش عند الاستلام'**
  String get cashOnDelivery;

  /// Cash payment for pickup
  ///
  /// In ar, this message translates to:
  /// **'كاش في الفرع'**
  String get cashAtPickup;

  /// Checkout button that opens the confirmation sheet
  ///
  /// In ar, this message translates to:
  /// **'راجع الطلب'**
  String get reviewOrder;

  /// Confirmation sheet tag
  ///
  /// In ar, this message translates to:
  /// **'أكّد طلبك'**
  String get confirmYourOrder;

  /// Confirmation sheet title for delivery
  ///
  /// In ar, this message translates to:
  /// **'{count} لـ {address}'**
  String orderSummaryTitle(String count, String address);

  /// Confirmation sheet title for pickup
  ///
  /// In ar, this message translates to:
  /// **'{count} هتستلمهم من {branch}'**
  String orderSummaryPickupTitle(String count, String branch);

  /// Order details box label
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الطلب'**
  String get orderDetails;

  /// Place the order
  ///
  /// In ar, this message translates to:
  /// **'أكّد الطلب'**
  String get confirmOrder;

  /// Go back to the cart from the confirmation sheet
  ///
  /// In ar, this message translates to:
  /// **'عدّل السلة'**
  String get editCart;

  /// Shown while the order is being placed
  ///
  /// In ar, this message translates to:
  /// **'بنبعت طلبك…'**
  String get placingOrder;

  /// Order success title
  ///
  /// In ar, this message translates to:
  /// **'طلبك وصل!'**
  String get orderPlacedTitle;

  /// Order success body
  ///
  /// In ar, this message translates to:
  /// **'{branch} بدأ يحضّر طلبك.'**
  String orderPlacedBody(String branch);

  /// Order number label
  ///
  /// In ar, this message translates to:
  /// **'رقم الطلب'**
  String get orderNumber;

  /// Button back to home
  ///
  /// In ar, this message translates to:
  /// **'رجوع للرئيسية'**
  String get backToHome;

  /// Note that the server prices the order
  ///
  /// In ar, this message translates to:
  /// **'الأسعار بتتأكد من الفرع لما تبعت الطلب.'**
  String get pricesUpdatedNote;

  /// place_order: unavailable_item
  ///
  /// In ar, this message translates to:
  /// **'فيه منتج في السلة مبقاش متاح. راجع السلة وجرّب تاني.'**
  String get errorItemUnavailable;

  /// Could not start a session before placing the order
  ///
  /// In ar, this message translates to:
  /// **'لازم تسجّل دخولك الأول عشان تبعت الطلب.'**
  String get errorSignInDisabled;

  /// Generic place order failure
  ///
  /// In ar, this message translates to:
  /// **'مقدرناش نبعت الطلب. جرّب تاني.'**
  String get errorPlaceOrder;

  /// Sign in tab/button
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signIn;

  /// Sign up tab
  ///
  /// In ar, this message translates to:
  /// **'حساب جديد'**
  String get signUp;

  /// Create account button
  ///
  /// In ar, this message translates to:
  /// **'اعمل الحساب'**
  String get createAccount;

  /// Sign out button
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get signOut;

  /// Auth screen title
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بيك في سكّر'**
  String get authWelcome;

  /// Auth screen subtitle
  ///
  /// In ar, this message translates to:
  /// **'سجّل دخولك عشان تطلب وتتابع طلباتك لحظة بلحظة.'**
  String get authSubtitle;

  /// Email field
  ///
  /// In ar, this message translates to:
  /// **'الإيميل'**
  String get email;

  /// Password field
  ///
  /// In ar, this message translates to:
  /// **'الباسورد'**
  String get password;

  /// Full name field
  ///
  /// In ar, this message translates to:
  /// **'اسمك'**
  String get fullName;

  /// Optional phone field
  ///
  /// In ar, this message translates to:
  /// **'رقم الموبايل (اختياري)'**
  String get phoneOptional;

  /// Phone field
  ///
  /// In ar, this message translates to:
  /// **'رقم الموبايل'**
  String get phone;

  /// Show password tooltip
  ///
  /// In ar, this message translates to:
  /// **'إظهار الباسورد'**
  String get showPassword;

  /// Email validation
  ///
  /// In ar, this message translates to:
  /// **'اكتب إيميل صحيح'**
  String get errorEmailInvalid;

  /// Password validation
  ///
  /// In ar, this message translates to:
  /// **'الباسورد لازم يكون 6 حروف على الأقل'**
  String get errorPasswordShort;

  /// Name validation
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسمك'**
  String get errorNameRequired;

  /// Wrong email or password
  ///
  /// In ar, this message translates to:
  /// **'الإيميل أو الباسورد مش مظبوط.'**
  String get authErrorInvalidCredentials;

  /// Email not confirmed
  ///
  /// In ar, this message translates to:
  /// **'لسه مأكدتش الإيميل. افتح اللينك اللي بعتناهولك.'**
  String get authErrorEmailNotConfirmed;

  /// Email already registered
  ///
  /// In ar, this message translates to:
  /// **'الإيميل ده عليه حساب بالفعل. سجّل دخول بيه.'**
  String get authErrorEmailTaken;

  /// Weak password
  ///
  /// In ar, this message translates to:
  /// **'الباسورد ضعيف، جرّب واحد أطول.'**
  String get authErrorWeakPassword;

  /// Invalid email from server
  ///
  /// In ar, this message translates to:
  /// **'الإيميل ده مش مقبول.'**
  String get authErrorInvalidEmail;

  /// Rate limited
  ///
  /// In ar, this message translates to:
  /// **'محاولات كتير ورا بعض. استنى شوية وجرّب تاني.'**
  String get authErrorRateLimited;

  /// Confirmation sent title
  ///
  /// In ar, this message translates to:
  /// **'أكّد إيميلك'**
  String get confirmEmailTitle;

  /// Confirmation sent body
  ///
  /// In ar, this message translates to:
  /// **'بعتنالك لينك على {email}. افتحه من الموبايل ده وهترجع للأبلكيشن متسجّل على طول.'**
  String confirmEmailBody(String email);

  /// Resend confirmation
  ///
  /// In ar, this message translates to:
  /// **'ابعت اللينك تاني'**
  String get resendLink;

  /// Snackbar after resend
  ///
  /// In ar, this message translates to:
  /// **'بعتنا اللينك تاني'**
  String get linkResent;

  /// Back to sign in after confirming
  ///
  /// In ar, this message translates to:
  /// **'أكدت؟ سجّل دخول'**
  String get haveAccountSignIn;

  /// Profile info card title
  ///
  /// In ar, this message translates to:
  /// **'بياناتي'**
  String get myInfo;

  /// Default address field
  ///
  /// In ar, this message translates to:
  /// **'عنوان التوصيل الأساسي'**
  String get defaultAddress;

  /// Save button
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// Saved snackbar
  ///
  /// In ar, this message translates to:
  /// **'اتحفظ'**
  String get saved;

  /// Settings section
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settings;

  /// Sign out confirm
  ///
  /// In ar, this message translates to:
  /// **'متأكد إنك عايز تخرج؟'**
  String get signOutConfirm;

  /// Cancel
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// Orders empty title
  ///
  /// In ar, this message translates to:
  /// **'لسه مطلبتش حاجة'**
  String get noOrdersTitle;

  /// Orders empty body
  ///
  /// In ar, this message translates to:
  /// **'أول طلب ليك هيظهر هنا وتقدر تتابعه لحظة بلحظة.'**
  String get noOrdersBody;

  /// Order details title
  ///
  /// In ar, this message translates to:
  /// **'طلب #{code}'**
  String orderTitle(String code);

  /// Track order button
  ///
  /// In ar, this message translates to:
  /// **'تابع طلبك'**
  String get trackOrder;

  /// Realtime badge
  ///
  /// In ar, this message translates to:
  /// **'تتبع لايف'**
  String get liveTracking;

  /// Status pending
  ///
  /// In ar, this message translates to:
  /// **'استلمنا طلبك'**
  String get statusPending;

  /// Status preparing
  ///
  /// In ar, this message translates to:
  /// **'بيتحضّر'**
  String get statusPreparing;

  /// Status on the way
  ///
  /// In ar, this message translates to:
  /// **'في الطريق'**
  String get statusOnTheWay;

  /// Status ready
  ///
  /// In ar, this message translates to:
  /// **'جاهز للاستلام'**
  String get statusReady;

  /// Status delivered (delivery)
  ///
  /// In ar, this message translates to:
  /// **'وصل'**
  String get statusDelivered;

  /// Status delivered (pickup)
  ///
  /// In ar, this message translates to:
  /// **'اتسلّم'**
  String get statusPickedUp;

  /// Status cancelled
  ///
  /// In ar, this message translates to:
  /// **'اتلغى'**
  String get statusCancelled;

  /// Pending description
  ///
  /// In ar, this message translates to:
  /// **'الفرع هيأكد طلبك خلال دقايق.'**
  String get statusPendingBody;

  /// Preparing description
  ///
  /// In ar, this message translates to:
  /// **'الحلواني بيجهّز طلبك دلوقتي.'**
  String get statusPreparingBody;

  /// On the way description
  ///
  /// In ar, this message translates to:
  /// **'الطيار خرج بطلبك وفي الطريق ليك.'**
  String get statusOnTheWayBody;

  /// Ready description
  ///
  /// In ar, this message translates to:
  /// **'طلبك مستنيك في الفرع.'**
  String get statusReadyBody;

  /// Delivered description
  ///
  /// In ar, this message translates to:
  /// **'بالهنا والشفا!'**
  String get statusDeliveredBody;

  /// Cancelled description
  ///
  /// In ar, this message translates to:
  /// **'الطلب ده اتلغى. لو عندك سؤال كلّم الفرع.'**
  String get statusCancelledBody;

  /// Order date label
  ///
  /// In ar, this message translates to:
  /// **'وقت الطلب'**
  String get orderedAt;

  /// Items section
  ///
  /// In ar, this message translates to:
  /// **'المنتجات'**
  String get items;

  /// More items suffix
  ///
  /// In ar, this message translates to:
  /// **'+{count}'**
  String moreItems(int count);

  /// My orders title
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get myOrders;

  /// Branches map title
  ///
  /// In ar, this message translates to:
  /// **'فروعنا'**
  String get branchesTitle;

  /// Nearest branch badge
  ///
  /// In ar, this message translates to:
  /// **'الأقرب ليك'**
  String get nearestToYou;

  /// Distance
  ///
  /// In ar, this message translates to:
  /// **'{km} كم'**
  String distanceKm(String km);

  /// Locate me tooltip
  ///
  /// In ar, this message translates to:
  /// **'حدد مكاني'**
  String get locateMe;

  /// Call branch
  ///
  /// In ar, this message translates to:
  /// **'اتصل'**
  String get callBranch;

  /// Directions
  ///
  /// In ar, this message translates to:
  /// **'الاتجاهات'**
  String get directions;

  /// Order from this branch
  ///
  /// In ar, this message translates to:
  /// **'اطلب من الفرع ده'**
  String get orderFromBranch;

  /// Pick branch (from checkout)
  ///
  /// In ar, this message translates to:
  /// **'اختار الفرع ده'**
  String get pickThisBranch;

  /// Open now
  ///
  /// In ar, this message translates to:
  /// **'مفتوح دلوقتي'**
  String get openNow;

  /// Closed now
  ///
  /// In ar, this message translates to:
  /// **'مقفول دلوقتي'**
  String get closedNow;

  /// Opening hours label
  ///
  /// In ar, this message translates to:
  /// **'مواعيد الشغل'**
  String get openingHours;

  /// Location services off
  ///
  /// In ar, this message translates to:
  /// **'اللوكيشن مقفول. افتحه عشان نعرفلك أقرب فرع.'**
  String get locationOff;

  /// Permission denied
  ///
  /// In ar, this message translates to:
  /// **'محتاجين إذن اللوكيشن عشان نعرفلك أقرب فرع.'**
  String get locationDenied;

  /// Location unavailable
  ///
  /// In ar, this message translates to:
  /// **'مقدرناش نحدد مكانك دلوقتي.'**
  String get locationUnavailable;

  /// Open settings
  ///
  /// In ar, this message translates to:
  /// **'افتح الإعدادات'**
  String get openSettings;

  /// Pick branch on map
  ///
  /// In ar, this message translates to:
  /// **'اختار من الخريطة'**
  String get chooseOnMap;

  /// url_launcher failed
  ///
  /// In ar, this message translates to:
  /// **'مقدرناش نفتح التطبيق ده على الموبايل.'**
  String get couldNotOpen;

  /// Home branches chip title
  ///
  /// In ar, this message translates to:
  /// **'فروعنا'**
  String get branchesNearYou;

  /// Home chip subtitle
  ///
  /// In ar, this message translates to:
  /// **'{count} فروع · شوفهم على الخريطة'**
  String branchesCountLabel(int count);

  /// Assistant screen title
  ///
  /// In ar, this message translates to:
  /// **'مساعد سكّر'**
  String get assistantTitle;

  /// Assistant intro
  ///
  /// In ar, this message translates to:
  /// **'قولّي نفسك في إيه، وأنا أختارلك وأضيفلك في السلة.'**
  String get assistantSubtitle;

  /// Starter prompt
  ///
  /// In ar, this message translates to:
  /// **'عايز تورتة عيد ميلاد شوكولاتة'**
  String get assistantPrompt1;

  /// Starter prompt
  ///
  /// In ar, this message translates to:
  /// **'إيه أحلى حاجة شرقي عندكم؟'**
  String get assistantPrompt2;

  /// Starter prompt
  ///
  /// In ar, this message translates to:
  /// **'معايا 300 جنيه، أجيب إيه؟'**
  String get assistantPrompt3;

  /// Starter prompt
  ///
  /// In ar, this message translates to:
  /// **'فين أقرب فرع ليا؟'**
  String get assistantPrompt4;

  /// Starter prompt
  ///
  /// In ar, this message translates to:
  /// **'إيه العروض النهارده؟'**
  String get assistantPrompt5;

  /// Chat input hint
  ///
  /// In ar, this message translates to:
  /// **'اكتب طلبك…'**
  String get assistantInputHint;

  /// Send tooltip
  ///
  /// In ar, this message translates to:
  /// **'ابعت'**
  String get send;

  /// Typing indicator label
  ///
  /// In ar, this message translates to:
  /// **'بيكتب…'**
  String get assistantTyping;

  /// Cart action chip
  ///
  /// In ar, this message translates to:
  /// **'اتضاف: {item}'**
  String actionAdded(String item);

  /// Undone action chip
  ///
  /// In ar, this message translates to:
  /// **'اتشال: {item}'**
  String actionUndone(String item);

  /// Undo
  ///
  /// In ar, this message translates to:
  /// **'تراجع'**
  String get undo;

  /// Clear chat
  ///
  /// In ar, this message translates to:
  /// **'محادثة جديدة'**
  String get newChat;

  /// Function has no LLM key
  ///
  /// In ar, this message translates to:
  /// **'المساعد لسه مش متفعّل. جرّب كمان شوية.'**
  String get assistantNotConfigured;

  /// Rate limited
  ///
  /// In ar, this message translates to:
  /// **'المساعد عليه ضغط دلوقتي. جرّب كمان دقيقة.'**
  String get assistantBusy;

  /// Generic assistant error
  ///
  /// In ar, this message translates to:
  /// **'حصلت مشكلة ومقدرتش أرد. جرّب تاني.'**
  String get assistantError;

  /// Empty reply
  ///
  /// In ar, this message translates to:
  /// **'مقدرتش ألاقي رد مناسب. جرّب تقولها بشكل تاني.'**
  String get assistantEmptyReply;

  /// Small AI note
  ///
  /// In ar, this message translates to:
  /// **'المساعد ممكن يغلط، راجع السلة قبل ما تطلب.'**
  String get assistantDisclaimer;

  /// Home recommendations title
  ///
  /// In ar, this message translates to:
  /// **'مقترح ليك'**
  String get recommendedTitle;

  /// Recommendations subtitle with occasion
  ///
  /// In ar, this message translates to:
  /// **'على ذوقك · {occasion}'**
  String recommendedFor(String occasion);

  /// Mic tap hint
  ///
  /// In ar, this message translates to:
  /// **'اضغط على المايك وكمّل ضاغط وإنت بتتكلم'**
  String get holdToTalk;

  /// Listening state
  ///
  /// In ar, this message translates to:
  /// **'بسمعك… سيب الزرار لما تخلص'**
  String get listening;

  /// Mic tooltip
  ///
  /// In ar, this message translates to:
  /// **'اتكلم'**
  String get voiceTooltip;

  /// Speech not available
  ///
  /// In ar, this message translates to:
  /// **'التعرّف على الكلام مش متاح على الموبايل ده.'**
  String get voiceUnavailable;

  /// Mic permission denied
  ///
  /// In ar, this message translates to:
  /// **'محتاجين إذن المايك عشان نسمعك.'**
  String get voiceNoPermission;

  /// Nothing recognized
  ///
  /// In ar, this message translates to:
  /// **'مسمعتش حاجة، جرّب تاني.'**
  String get voiceNothingHeard;

  /// Product info tile
  ///
  /// In ar, this message translates to:
  /// **'طازة كل يوم'**
  String get freshDaily;

  /// Product info tile
  ///
  /// In ar, this message translates to:
  /// **'توصيل أو استلام'**
  String get deliveryOrPickup;

  /// Product info tile
  ///
  /// In ar, this message translates to:
  /// **'الدفع كاش'**
  String get cashPayment;

  /// About entry/title
  ///
  /// In ar, this message translates to:
  /// **'عن سكّر'**
  String get aboutApp;

  /// About tagline
  ///
  /// In ar, this message translates to:
  /// **'حلويات مصرية بطعم زمان، تطلبها من الموبايل في ثواني.'**
  String get aboutTagline;

  /// Version label
  ///
  /// In ar, this message translates to:
  /// **'الإصدار {version}'**
  String appVersion(String version);

  /// About features header
  ///
  /// In ar, this message translates to:
  /// **'في سكّر تقدر'**
  String get aboutFeatures;

  /// Feature
  ///
  /// In ar, this message translates to:
  /// **'تتصفح المنيو كله بالصور والأسعار'**
  String get featureMenu;

  /// Feature
  ///
  /// In ar, this message translates to:
  /// **'تطلب من مساعد سكّر بالمصري، كتابة أو بصوتك'**
  String get featureAssistant;

  /// Feature
  ///
  /// In ar, this message translates to:
  /// **'تتابع طلبك لحظة بلحظة'**
  String get featureTracking;

  /// Feature
  ///
  /// In ar, this message translates to:
  /// **'تلاقي أقرب فرع ليك على الخريطة'**
  String get featureBranches;

  /// Feature
  ///
  /// In ar, this message translates to:
  /// **'تشوف اقتراحات على ذوقك وعلى حسب المناسبة'**
  String get featureRecommendations;

  /// Credits header
  ///
  /// In ar, this message translates to:
  /// **'شكر وتقدير'**
  String get credits;

  /// Credit
  ///
  /// In ar, this message translates to:
  /// **'الصور من Unsplash'**
  String get creditPhotos;

  /// Credit
  ///
  /// In ar, this message translates to:
  /// **'الخرائط © OpenStreetMap'**
  String get creditMaps;

  /// Credit
  ///
  /// In ar, this message translates to:
  /// **'المساعد شغال بـ Google Gemini'**
  String get creditAi;

  /// Footer
  ///
  /// In ar, this message translates to:
  /// **'معمول بحب في مصر'**
  String get madeInEgypt;

  /// Card payment option
  ///
  /// In ar, this message translates to:
  /// **'بطاقة بنكية'**
  String get payByCard;

  /// Coming soon badge
  ///
  /// In ar, this message translates to:
  /// **'قريباً'**
  String get cardSoon;

  /// Tapped the card option
  ///
  /// In ar, this message translates to:
  /// **'الدفع بالبطاقة جاي قريب. دلوقتي الدفع كاش.'**
  String get cardSoonMessage;

  /// Quick reply
  ///
  /// In ar, this message translates to:
  /// **'إيه العروض النهارده؟'**
  String get quickOffers;

  /// Quick reply
  ///
  /// In ar, this message translates to:
  /// **'عندك حاجة أرخص؟'**
  String get quickCheaper;

  /// Quick reply
  ///
  /// In ar, this message translates to:
  /// **'فين أقرب فرع ليا؟'**
  String get quickNearestBranch;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
