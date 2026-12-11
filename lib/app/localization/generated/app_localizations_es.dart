// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'ProductLens';

  @override
  String get tagline => 'Descubre. Compara. Compra mejor.';

  @override
  String get navHome => 'Inicio';

  @override
  String get navExplore => 'Explorar';

  @override
  String get navFavorites => 'Favoritos';

  @override
  String get navProfile => 'Perfil';

  @override
  String get scanCta => 'Escanear un producto';

  @override
  String get scanCtaHint => 'Apunta la cámara a un código de barras';

  @override
  String get searchHint => 'Buscar productos por nombre';

  @override
  String get homeGreetingMorning => 'Buenos días';

  @override
  String get homeGreetingAfternoon => 'Buenas tardes';

  @override
  String get homeGreetingEvening => 'Buenas noches';

  @override
  String get homeHeadline => 'Mira con claridad antes de comprar.';

  @override
  String get homeSubtitle =>
      'Escanea un código de barras o busca un producto. ProductLens solo muestra información que se puede verificar.';

  @override
  String get recentTitle => 'Vistos recientemente';

  @override
  String get recentEmpty =>
      'Todavía no hay escaneos. El historial aparecerá aquí cuando consultes un producto.';

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get favoritesEmpty =>
      'Guarda productos para volver a ellos. Permanecen disponibles sin conexión.';

  @override
  String get exploreTitle => 'Explorar categorías';

  @override
  String get exploreSubtitle =>
      'Navega por tipo. Los filtros aparecen cuando hay datos suficientes.';

  @override
  String get compareTitle => 'Comparar productos';

  @override
  String get compareSubtitle =>
      'Elige hasta tres productos y compara solo los datos que tienen en común.';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get appearance => 'Apariencia';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get language => 'Idioma';

  @override
  String get languageEnglish => 'Inglés';

  @override
  String get languageSpanish => 'Español';

  @override
  String get about => 'Acerca de';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get terms => 'Términos de uso';

  @override
  String appVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get scanTitle => 'Escáner';

  @override
  String get scanBody =>
      'Apunta la cámara a un código de barras para identificar un producto. También puedes escribir el código si la etiqueta no se lee bien.';

  @override
  String get scanManualHint => 'Introduce un código de barras';

  @override
  String get comingSoon => 'Listo cuando tú lo estés';

  @override
  String get retry => 'Reintentar';

  @override
  String get close => 'Cerrar';

  @override
  String get categoryFood => 'Alimentos y bebidas';

  @override
  String get categoryBeauty => 'Belleza y cuidado personal';

  @override
  String get categoryHealth => 'Salud y bienestar';

  @override
  String get categoryHousehold => 'Hogar';

  @override
  String get categoryPets => 'Mascotas';

  @override
  String get categoryElectronics => 'Electrónica';

  @override
  String get categoryOther => 'Otros';

  @override
  String get privacyBody =>
      'ProductLens guarda favoritos, historial y preferencias en este dispositivo. Los datos de producto se solicitan a catálogos abiertos solo cuando haces una consulta. Esta versión no requiere cuenta.';

  @override
  String get termsBody =>
      'ProductLens te ayuda a revisar información pública de productos. No inventa precios, ingredientes ni puntuaciones. Verifica siempre los datos críticos en el envase.';

  @override
  String get foundationNote =>
      'Una forma más clara de entender lo que compras.';

  @override
  String get errorGeneric => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get offlineNotice =>
      'Estás sin conexión. Los productos guardados siguen disponibles.';
}
