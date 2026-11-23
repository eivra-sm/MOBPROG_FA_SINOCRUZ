import 'package:flutter/material.dart';

class AppConfig {
  AppConfig._();

  static const String geocodingHost = 'geocoding-api.open-meteo.com';
  static const String geocodingPath = '/v1/search';
  static const String forecastHost = 'api.open-meteo.com';
  static const String forecastPath = '/v1/forecast';
  static const Duration requestTimeout = Duration(seconds: 12);
  static const String defaultCity = 'Quezon City';
  static const List<String> quickCities = [
    'Quezon City',
    'Manila',
    'Antipolo',
    'Tarlac',
    'Taiwan',
  ];

  static const Color seedColor = Color.fromARGB(255, 29, 122, 184);
  static const Color heroGradientStart = Color.fromARGB(255, 6, 72, 159);
  static const Color heroGradientEnd = Color.fromARGB(255, 104, 159, 214);

  static const Color scoreGreat = Color.fromARGB(255, 52, 145, 56);
  static const Color scoreFair = Color.fromARGB(255, 221, 129, 25);
  static const Color scorePoor = Color.fromARGB(255, 208, 59, 59);

  static const double padSmall = 8;
  static const double padMedium = 16;
  static const double padLarge = 24;
  static const double radiusSmall = 8;
  static const double radiusCard = 14;
}
