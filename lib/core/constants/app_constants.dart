class AppConstants {
  static const String appName = 'ProductLens';
  static const String tagline = 'Discover. Compare. Buy Smart.';
  static const String applicationId = 'com.sentencia.sql.lens';
  static const String userAgent = 'ProductLens/1.0 (com.sentencia.sql.lens)';
  static const String appVersion = '1.0.0';

  static const int maxComparisonProducts = 3;
  static const Duration networkTimeout = Duration(seconds: 12);

  static const List<ProductCategory> defaultCategories = [
    ProductCategory.foodAndBeverages,
    ProductCategory.beautyAndPersonalCare,
    ProductCategory.healthAndWellness,
    ProductCategory.household,
    ProductCategory.petProducts,
    ProductCategory.electronics,
    ProductCategory.other,
  ];
}

enum ProductCategory {
  foodAndBeverages,
  beautyAndPersonalCare,
  healthAndWellness,
  household,
  petProducts,
  electronics,
  other,
}

extension ProductCategoryX on ProductCategory {
  String get storageKey => name;
}
