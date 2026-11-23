import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:fa5_creativity_app/model/city_location.dart';
import 'package:fa5_creativity_app/model/walk_forecast.dart';
import 'package:http/http.dart' as http;

class WeatherServiceException implements Exception {
  const WeatherServiceException(this.message);
  final String message;

  @override
  String toString() => message;
}

class WeatherService {
  Future<List<CityLocation>> searchCities({required String query}) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return [];

    final url = Uri.https(AppConfig.geocodingHost, AppConfig.geocodingPath, {
      'name': trimmed,
      'count': '5',
      'language': 'en',
      'format': 'json',
    });

    try {
      final response = await http.get(url).timeout(AppConfig.requestTimeout);

      if (response.statusCode >= 400) {
        throw WeatherServiceException(
          'City search failed (Error ${response.statusCode}). Please try again.',
        );
      }

      final Map<String, dynamic> responseBody = jsonDecode(response.body);
      final List<dynamic>? results = responseBody['results'] as List<dynamic>?;

      if (results == null || results.isEmpty) {
        return [];
      }
      return results
          .whereType()
          .map((item) => CityLocation.fromJson(item))
          .toList();
    } on SocketException {
      throw const WeatherServiceException(
        'No internet connection. Check your network and try again. Thank you!',
      );
    } on TimeoutException {
      throw const WebSocketException('Request timed out! Please try again.');
    } on FormatException {
      throw const WeatherServiceException(
        'Received an unexpected response from the location service.',
      );
    } on WeatherServiceException {
      rethrow;
    } catch (_) {
      throw const WeatherServiceException(
        'Something went wrong while searching for that city.',
      );
    }
  }

  Future<WalkForecast> getForecast({required CityLocation location}) async {
    final url = Uri.https(AppConfig.forecastHost, AppConfig.forecastPath, {
      'latitude': location.latitude.toString(),
      'longitude': location.longitude.toString(),
      'hourly': 'temperature_2m,apparent_temperature,relative_humidity_2m,precipitation_probability,wind_speed_10m,uv_index,weather_code',
      'timezone': 'auto',
      'forecast_days': '2',
    });

    try {
      final response = await http.get(url).timeout(AppConfig.requestTimeout);

      if (response.statusCode >= 400) {
        throw WeatherServiceException(
          'Failed to fecth forecast (Error ${response.statusCode}).',
        );
      }

      final Map<String, dynamic> responseBody = jsonDecode(response.body);
      return WalkForecast.fromJson(responseBody, location);
    } on SocketException {
      throw const WeatherServiceException(
        'It looks like you are offline. Reconnect and tap try again. Thank you!',
      );
    } on TimeoutException {
      throw const WebSocketException(
        'The weather server took long enough to responsd. Please try again.',
      );
    } on FormatException {
      throw const WeatherServiceException(
        'Could not read the forecast data from Open-Meteo.',
      );
    } on WeatherServiceException {
      rethrow;
    } catch (_) {
      throw const WeatherServiceException(
        'Unable to load the weather data right now.',
      );
    }
  }
}
