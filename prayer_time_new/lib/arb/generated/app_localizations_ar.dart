// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get favorite => 'المحبذة';

  @override
  String get city => 'مكان';

  @override
  String get proximity => 'الاقرب';

  @override
  String get quibla => 'قبلة';

  @override
  String get iqama => 'اقامة';

  @override
  String get countrySelection => 'Country Selection';

  @override
  String get region => 'Region';

  @override
  String get currentLocation => 'Current Location';

  @override
  String get lastKnownLocation => 'Last Known Location';
}
