import 'package:fa5_creativity_app/model/city_location.dart';
import 'package:fa5_creativity_app/model/hourly_slot.dart';

class BestWindow {
  const BestWindow({
    required this.startSlot,
    required this.endSlot,
    required this.averageScore,
  });

  final HourlySlot startSlot;
  final HourlySlot endSlot;
  final int averageScore;

  String get rangeLabel {
    final endTime = endSlot.time.add(const Duration(hours: 1));
    final h12 = endTime.hour % 12 == 0 ? 12 : endTime.hour % 12;
    final period = endTime.hour < 12 ? 'AM' : 'PM';
    return '${startSlot.formattedHour} - $h12:00 $period';
  }
}

class WalkForecast {
  final CityLocation location;
  final List<HourlySlot> allSlots;

  WalkForecast.fromData({required this.location, required this.allSlots});

  factory WalkForecast.fromJson(
    Map<String, dynamic> json,
    CityLocation location,
  ) {
    final hourly = (json['hourly'] as Map<String, dynamic>?) ?? {};
    final times = (hourly['time'] as List<dynamic>?) ?? [];
    final temps = (hourly['temperature_2m'] as List<dynamic>?) ?? [];
    final feels = (hourly['apparent_temperature'] as List<dynamic>?) ?? [];
    final humidities = (hourly['relative_humidity_2m'] as List<dynamic>?) ?? [];
    final rains = (hourly['precipitation_probability'] as List<dynamic>?) ?? [];
    final winds = (hourly['wind_speed_10m'] as List<dynamic>?) ?? [];
    final uvs = (hourly['uv_index'] as List<dynamic>?) ?? [];
    final codes = (hourly['weather_code'] as List<dynamic>?) ?? [];

    final parsedSlots = <HourlySlot>[];
    for (int i = 0; i < times.length; i++) {
      final parsedTime = DateTime.tryParse(times[i].toString());
      if (parsedTime == null) continue;

      parsedSlots.add(
        HourlySlot.fromData(
          time: parsedTime,
          temperatureC: _doubleAt(temps, i),
          feelsLikeC: _doubleAt(feels, i),
          humidityPercent: _intAt(humidities, i),
          rainProbability: _intAt(rains, i),
          windSpeedKmh: _doubleAt(winds, i),
          uvIndex: _doubleAt(uvs, i),
          weatherCode: _intAt(codes, i),
        ),
      );
    }
    return WalkForecast.fromData(location: location, allSlots: parsedSlots);
  }

  static double _doubleAt(List<dynamic> list, int index) {
    if (index >= list.length || list[index] == null) return 0.0;
    return (list[index] as num).toDouble();
  }

  static int _intAt(List<dynamic> list, int index) {
    if (index >= list.length || list[index] == null) return 0;
    return (list[index] as num).toInt();
  }

  List<HourlySlot> slotsForDay(int dayOffset) {
    final start = dayOffset * 24;
    if (start >= allSlots.length) return [];
    final end = (start + 24).clamp(0, allSlots.length);
    return allSlots.sublist(start, end);
  }

  BestWindow? bestTwoHourWindow(int dayOffset) {
    final daySlots = slotsForDay(dayOffset)
        .where((s) => s.time.hour >= 5 && s.time.hour <= 21)
        .toList();

    if (daySlots.length < 2) return null;

    BestWindow? best;
    for (int i = 0; i < daySlots.length - 1; i++) {
      final avg =
          ((daySlots[i].comfortScore + daySlots[i + 1].comfortScore) / 2)
              .round();

      if (best == null || avg > best.averageScore) {
        best = BestWindow(
          startSlot: daySlots[i],
          endSlot: daySlots[i + 1],
          averageScore: avg,
        );
      }
    }
    return best;
  }
}
