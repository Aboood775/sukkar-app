// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Sukkar';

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
  String get errorSignInDisabled => 'Please sign in before placing the order.';

  @override
  String get errorPlaceOrder => 'We couldn\'t place the order. Try again.';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'New account';

  @override
  String get createAccount => 'Create account';

  @override
  String get signOut => 'Sign out';

  @override
  String get authWelcome => 'Welcome to Sukkar';

  @override
  String get authSubtitle => 'Sign in to order and follow your orders live.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get fullName => 'Your name';

  @override
  String get phoneOptional => 'Mobile number (optional)';

  @override
  String get phone => 'Mobile number';

  @override
  String get showPassword => 'Show password';

  @override
  String get errorEmailInvalid => 'Enter a valid email';

  @override
  String get errorPasswordShort => 'Password must be at least 6 characters';

  @override
  String get errorNameRequired => 'Enter your name';

  @override
  String get authErrorInvalidCredentials => 'Wrong email or password.';

  @override
  String get authErrorEmailNotConfirmed =>
      'Your email isn\'t confirmed yet. Open the link we sent you.';

  @override
  String get authErrorEmailTaken =>
      'This email already has an account. Sign in instead.';

  @override
  String get authErrorWeakPassword =>
      'That password is too weak, try a longer one.';

  @override
  String get authErrorInvalidEmail => 'This email address isn\'t accepted.';

  @override
  String get authErrorRateLimited =>
      'Too many attempts. Wait a bit and try again.';

  @override
  String get confirmEmailTitle => 'Confirm your email';

  @override
  String confirmEmailBody(String email) {
    return 'We sent a link to $email. Open it on this phone and you\'ll land back in the app, signed in.';
  }

  @override
  String get resendLink => 'Resend link';

  @override
  String get linkResent => 'Link sent again';

  @override
  String get haveAccountSignIn => 'Confirmed? Sign in';

  @override
  String get myInfo => 'My details';

  @override
  String get defaultAddress => 'Default delivery address';

  @override
  String get save => 'Save';

  @override
  String get saved => 'Saved';

  @override
  String get settings => 'Settings';

  @override
  String get signOutConfirm => 'Sign out of your account?';

  @override
  String get cancel => 'Cancel';

  @override
  String get noOrdersTitle => 'No orders yet';

  @override
  String get noOrdersBody =>
      'Your first order will show up here, with live tracking.';

  @override
  String orderTitle(String code) {
    return 'Order #$code';
  }

  @override
  String get trackOrder => 'Track your order';

  @override
  String get liveTracking => 'Live';

  @override
  String get statusPending => 'Order received';

  @override
  String get statusPreparing => 'Being prepared';

  @override
  String get statusOnTheWay => 'On the way';

  @override
  String get statusReady => 'Ready for pickup';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusPickedUp => 'Picked up';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusPendingBody =>
      'The branch will confirm your order in a few minutes.';

  @override
  String get statusPreparingBody => 'Your order is being prepared right now.';

  @override
  String get statusOnTheWayBody => 'The rider is on the way with your order.';

  @override
  String get statusReadyBody => 'Your order is waiting for you at the branch.';

  @override
  String get statusDeliveredBody => 'Enjoy!';

  @override
  String get statusCancelledBody =>
      'This order was cancelled. Call the branch if you have questions.';

  @override
  String get orderedAt => 'Ordered';

  @override
  String get items => 'Items';

  @override
  String moreItems(int count) {
    return '+$count';
  }

  @override
  String get myOrders => 'My orders';

  @override
  String get branchesTitle => 'Our branches';

  @override
  String get nearestToYou => 'Nearest';

  @override
  String distanceKm(String km) {
    return '$km km';
  }

  @override
  String get locateMe => 'Find me';

  @override
  String get callBranch => 'Call';

  @override
  String get directions => 'Directions';

  @override
  String get orderFromBranch => 'Order from here';

  @override
  String get pickThisBranch => 'Choose this branch';

  @override
  String get openNow => 'Open now';

  @override
  String get closedNow => 'Closed now';

  @override
  String get openingHours => 'Opening hours';

  @override
  String get locationOff =>
      'Location is off. Turn it on to find your nearest branch.';

  @override
  String get locationDenied =>
      'We need location permission to find your nearest branch.';

  @override
  String get locationUnavailable => 'We couldn\'t get your location right now.';

  @override
  String get openSettings => 'Open settings';

  @override
  String get chooseOnMap => 'Pick on the map';

  @override
  String get couldNotOpen => 'Couldn\'t open that on this phone.';

  @override
  String get branchesNearYou => 'Our branches';

  @override
  String branchesCountLabel(int count) {
    return '$count branches · see them on the map';
  }

  @override
  String get assistantTitle => 'Sukkar assistant';

  @override
  String get assistantSubtitle =>
      'Tell me what you\'re craving and I\'ll pick it and add it to your cart.';

  @override
  String get assistantPrompt1 => 'A chocolate birthday cake';

  @override
  String get assistantPrompt2 => 'What\'s your best oriental sweet?';

  @override
  String get assistantPrompt3 => 'I have EGP 300, what should I get?';

  @override
  String get assistantPrompt4 => 'Where\'s my nearest branch?';

  @override
  String get assistantPrompt5 => 'What are today\'s offers?';

  @override
  String get assistantInputHint => 'Type your order…';

  @override
  String get send => 'Send';

  @override
  String get assistantTyping => 'Typing…';

  @override
  String actionAdded(String item) {
    return 'Added: $item';
  }

  @override
  String actionUndone(String item) {
    return 'Removed: $item';
  }

  @override
  String get undo => 'Undo';

  @override
  String get newChat => 'New chat';

  @override
  String get assistantNotConfigured =>
      'The assistant isn\'t switched on yet. Try again later.';

  @override
  String get assistantBusy =>
      'The assistant is busy right now. Try again in a minute.';

  @override
  String get assistantError =>
      'Something went wrong and I couldn\'t reply. Try again.';

  @override
  String get assistantEmptyReply =>
      'I couldn\'t find a good answer. Try saying it another way.';

  @override
  String get assistantDisclaimer =>
      'The assistant can make mistakes; check your cart before ordering.';

  @override
  String get recommendedTitle => 'Picked for you';

  @override
  String recommendedFor(String occasion) {
    return 'Your taste · $occasion';
  }

  @override
  String get holdToTalk => 'Press and hold the mic while you talk';

  @override
  String get listening => 'Listening… let go when you\'re done';

  @override
  String get voiceTooltip => 'Talk';

  @override
  String get voiceUnavailable =>
      'Speech recognition isn\'t available on this phone.';

  @override
  String get voiceNoPermission => 'We need microphone permission to hear you.';

  @override
  String get voiceNothingHeard => 'I didn\'t catch that, try again.';

  @override
  String get freshDaily => 'Fresh every day';

  @override
  String get deliveryOrPickup => 'Delivery or pickup';

  @override
  String get cashPayment => 'Pay in cash';

  @override
  String get aboutApp => 'About Sukkar';

  @override
  String get aboutTagline =>
      'Egyptian sweets with an old-school taste, ordered from your phone in seconds.';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String get aboutFeatures => 'With Sukkar you can';

  @override
  String get featureMenu => 'Browse the whole menu with photos and prices';

  @override
  String get featureAssistant =>
      'Order from the Sukkar assistant in Egyptian Arabic, typed or spoken';

  @override
  String get featureTracking => 'Track your order live';

  @override
  String get featureBranches => 'Find your nearest branch on the map';

  @override
  String get featureRecommendations =>
      'Get picks that match your taste and the occasion';

  @override
  String get credits => 'Credits';

  @override
  String get creditPhotos => 'Photos from Unsplash';

  @override
  String get creditMaps => 'Maps © OpenStreetMap contributors';

  @override
  String get creditAi => 'Assistant powered by Google Gemini';

  @override
  String get madeInEgypt => 'Made with love in Egypt';

  @override
  String get payByCard => 'Bank card';

  @override
  String get cardSoon => 'Soon';

  @override
  String get cardSoonMessage =>
      'Card payment is coming soon. For now, pay in cash.';

  @override
  String get quickOffers => 'Any offers today?';

  @override
  String get quickCheaper => 'Anything cheaper?';

  @override
  String get quickNearestBranch => 'Where\'s my nearest branch?';
}
