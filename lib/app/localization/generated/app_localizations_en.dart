// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'ProductLens';

  @override
  String get tagline => 'Discover. Compare. Buy Smart.';

  @override
  String get navHome => 'Home';

  @override
  String get navExplore => 'Explore';

  @override
  String get navFavorites => 'Favorites';

  @override
  String get navProfile => 'Profile';

  @override
  String get scanCta => 'Scan a product';

  @override
  String get scanCtaHint => 'Point the camera at a barcode';

  @override
  String get searchHint => 'Search products by name';

  @override
  String get homeGreetingMorning => 'Good morning';

  @override
  String get homeGreetingAfternoon => 'Good afternoon';

  @override
  String get homeGreetingEvening => 'Good evening';

  @override
  String get homeHeadline => 'See clearly before you buy.';

  @override
  String get homeSubtitle =>
      'Scan a barcode or search a product. ProductLens only shows information that can be verified.';

  @override
  String get recentTitle => 'Recently viewed';

  @override
  String get recentEmpty =>
      'Nothing scanned yet. Your history will live here once you look up a product.';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesEmpty =>
      'Save products you want to revisit. They stay available offline.';

  @override
  String get exploreTitle => 'Explore categories';

  @override
  String get exploreSubtitle =>
      'Browse by type. More filters appear when there is enough catalog data.';

  @override
  String get compareTitle => 'Compare products';

  @override
  String get compareSubtitle =>
      'Select up to three products and compare only the facts they share.';

  @override
  String get profileTitle => 'Profile';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Spanish';

  @override
  String get about => 'About';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get terms => 'Terms of use';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String get scanTitle => 'Scanner';

  @override
  String get scanBody =>
      'Point your camera at a barcode to identify a product. You can also type the code if the label is hard to read.';

  @override
  String get scanManualHint => 'Enter a barcode';

  @override
  String get comingSoon => 'Ready when you are';

  @override
  String get retry => 'Try again';

  @override
  String get close => 'Close';

  @override
  String get categoryFood => 'Food & Beverages';

  @override
  String get categoryBeauty => 'Beauty & Personal Care';

  @override
  String get categoryHealth => 'Health & Wellness';

  @override
  String get categoryHousehold => 'Household';

  @override
  String get categoryPets => 'Pet Products';

  @override
  String get categoryElectronics => 'Electronics';

  @override
  String get categoryOther => 'Other';

  @override
  String get privacyBody =>
      'ProductLens stores favorites, history, and preferences on this device. Product data is requested from open catalogs only when you look something up. No account is required in this version.';

  @override
  String get termsBody =>
      'ProductLens helps you review publicly available product information. It does not invent prices, ingredients, or scores. Always verify critical details on the product packaging.';

  @override
  String get foundationNote => 'A calmer way to understand what you buy.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get offlineNotice =>
      'You\'re offline. Saved products are still available.';
}
