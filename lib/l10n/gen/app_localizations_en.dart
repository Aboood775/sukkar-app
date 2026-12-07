// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'El Abd';

  @override
  String get navHome => 'Home';

  @override
  String get navMenu => 'Menu';

  @override
  String get navAssistant => 'Assistant';

  @override
  String get navOrders => 'Orders';

  @override
  String get navProfile => 'Profile';

  @override
  String get comingSoonTitle => 'Coming soon';

  @override
  String get comingSoonBody =>
      'We\'re working on this part. Check back in the next update.';

  @override
  String get language => 'Language';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get conceptNote => 'Concept app – unofficial';

  @override
  String priceAmount(String amount) {
    return 'EGP $amount';
  }

  @override
  String priceFrom(String price) {
    return 'from $price';
  }

  @override
  String get homeGreeting => 'Welcome 👋';

  @override
  String get homeHeadline => 'What are you craving today?';

  @override
  String get searchHint => 'Search konafa, cakes, gateaux…';

  @override
  String get categoriesTitle => 'Categories';

  @override
  String get seeAll => 'See all';

  @override
  String get featuredTitle => 'Most ordered';

  @override
  String get allCategories => 'All';

  @override
  String get orderNow => 'Order now';

  @override
  String get offerProductsTitle => 'In this offer';

  @override
  String get chooseOption => 'Choose a size';

  @override
  String get priceChangesWithOption => 'Price depends on your choice';

  @override
  String get quantity => 'Quantity';

  @override
  String get addToCart => 'Add to cart';

  @override
  String get addedToCartSoon => 'The cart is coming in the next update';

  @override
  String get unavailable => 'Not available right now';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorNetwork => 'Check your internet connection and try again.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again shortly.';

  @override
  String get retry => 'Try again';

  @override
  String get emptyProductsTitle => 'No products';

  @override
  String get emptyProductsBody => 'Nothing here yet. Try another category.';

  @override
  String emptySearchTitle(String query) {
    return 'No results for “$query”';
  }

  @override
  String get emptySearchBody => 'Try another word, or search in Arabic.';

  @override
  String get productNotFound => 'This product doesn\'t exist';

  @override
  String get backToMenu => 'Back to menu';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get deliveryChipTitle => 'Choose a delivery address';

  @override
  String get deliveryAvailable => 'Delivery available';

  @override
  String get notifications => 'Notifications';

  @override
  String get todayOffers => 'Today\'s offers';

  @override
  String offerUntil(String date) {
    return 'until $date';
  }

  @override
  String get later => 'Later';

  @override
  String get orderItNow => 'Order it now';

  @override
  String get offerTag => 'Offer';

  @override
  String get back => 'Back';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'Like my phone';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';
}
