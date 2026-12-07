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

  @override
  String get cart => 'Cart';

  @override
  String cartItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get viewCart => 'View cart';

  @override
  String get addedToCart => 'Added to cart';

  @override
  String get emptyCartTitle => 'Your cart is empty';

  @override
  String get emptyCartBody => 'Add something sweet from the menu.';

  @override
  String get goToMenu => 'Go to menu';

  @override
  String get clearCart => 'Clear cart';

  @override
  String get remove => 'Remove';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get deliveryFee => 'Delivery';

  @override
  String get deliveryFeeLater => 'Shown at checkout';

  @override
  String get free => 'Free';

  @override
  String get total => 'Total';

  @override
  String get continueToCheckout => 'Continue';

  @override
  String get checkout => 'Checkout';

  @override
  String get orderTypeDelivery => 'Delivery';

  @override
  String get orderTypePickup => 'Pickup';

  @override
  String get branch => 'Branch';

  @override
  String get chooseBranch => 'Choose a branch';

  @override
  String get deliveryAddress => 'Delivery address';

  @override
  String get addressHint => 'Street, building, floor, apartment';

  @override
  String get addressRequired => 'Write the delivery address';

  @override
  String get branchRequired => 'Choose a branch';

  @override
  String get notes => 'Notes (optional)';

  @override
  String get notesHint => 'e.g. the name to write on the cake';

  @override
  String get payment => 'Payment';

  @override
  String get cashOnDelivery => 'Cash on delivery';

  @override
  String get cashAtPickup => 'Cash at pickup';

  @override
  String get reviewOrder => 'Review order';

  @override
  String get confirmYourOrder => 'Confirm your order';

  @override
  String orderSummaryTitle(String count, String address) {
    return '$count items for delivery to $address';
  }

  @override
  String orderSummaryPickupTitle(String count, String branch) {
    return '$count items for pickup from $branch';
  }

  @override
  String get orderDetails => 'Order details';

  @override
  String get confirmOrder => 'Confirm order';

  @override
  String get editCart => 'Edit cart';

  @override
  String get placingOrder => 'Placing your order…';

  @override
  String get orderPlacedTitle => 'Order placed!';

  @override
  String orderPlacedBody(String branch) {
    return '$branch is preparing your order.';
  }

  @override
  String get orderNumber => 'Order number';

  @override
  String get backToHome => 'Back to home';

  @override
  String get pricesUpdatedNote =>
      'Prices are confirmed by the branch when you place the order.';

  @override
  String get errorItemUnavailable =>
      'An item in your cart is no longer available. Review your cart and try again.';

  @override
  String get errorSignInDisabled =>
      'We couldn\'t start a session to place the order. Try again shortly.';

  @override
  String get errorPlaceOrder => 'We couldn\'t place the order. Try again.';
}
