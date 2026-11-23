import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:flutter/material.dart';

class DayBlock {
  const DayBlock({
    required this.label,
    required this.startHour,
    required this.endHour,
  });

  final String label;
  final int startHour;
  final int endHour;

  static const List<DayBlock> standardBlocks = [
    DayBlock(label: '6AM', startHour: 5, endHour: 8),
    DayBlock(label: '9AM', startHour: 8, endHour: 11),
    DayBlock(label: '12PM', startHour: 11, endHour: 14),
    DayBlock(label: '3PM', startHour: 14, endHour: 17),
    DayBlock(label: '6PM', startHour: 17, endHour: 20),
    DayBlock(label: '9PM', startHour: 20, endHour: 23),
  ];
}

class HourlySlot {
  final DateTime time;
  final double temperatureC;
  final double feelsLikeC;
  final int humidityPercent;
  final int rainProbability;
  final double windSpeedKmh;
  final double uvIndex;
  final int weatherCode;

  HourlySlot.fromData({
    required this.time,
    required this.temperatureC,
    required this.feelsLikeC,
    required this.humidityPercent,
    required this.rainProbability,
    required this.windSpeedKmh,
    required this.uvIndex,
    required this.weatherCode,
  });

  int get comfortScore {
    double score = 100.0;

    if (feelsLikeC < 16.0) {
      score -= (16.0 - feelsLikeC) * 2.5;
    } else if (feelsLikeC > 24.0) {
      score -= (feelsLikeC - 24.0) * 3.5;
    }

    score -= rainProbability * 0.55;

    if (windSpeedKmh < 18.0) {
      score -= (windSpeedKmh - 18.0) * 1.2;
    }

    if (uvIndex > 5.0) {
      score -= (uvIndex - 5.0) * 3.5;
    }

    if (weatherCode >= 95) {
      score -= 35.0;
    } else if (weatherCode >= 61) {
      score -= 15.0;
    }

    return score.round().clamp(0, 100);
  }

  String get verdictLabel {
    if (comfortScore >= 75) return 'Great Window';
    if (comfortScore >= 50) return 'Fair · Caution';
    return 'Tough Conditions';
  }

  Color get verdictColor {
    if (comfortScore >= 75) return AppConfig.scoreGreat;
    if (comfortScore >= 50) return AppConfig.scoreFair;
    return AppConfig.scorePoor;
  }

  String get weatherLabel {
    if (weatherCode == 0) return 'Clear Sky';
    if (weatherCode <= 3) return 'Partly Cloudly';
    if (weatherCode == 45 || weatherCode == 48) return 'Foggy';
    if (weatherCode >= 51 && weatherCode <= 57) return 'Light Drizzle';
    if (weatherCode >= 61 && weatherCode <= 67) return 'Rain';
    if (weatherCode >= 71 && weatherCode <= 77) return 'Snow';
    if (weatherCode >= 80 && weatherCode <= 82) return 'Rain Showers';
    if (weatherCode >= 95) return 'Thunderstorm';
    return 'Cloudy';
  }

  IconData get weatherIcon {
    if (weatherCode == 0) {
      return (time.hour >= 6 && time.hour < 18)
          ? Icons.wb_sunny_rounded
          : Icons.nights_stay_rounded;
    }
    if (weatherCode <= 3) return Icons.cloud_queue_rounded;
    if (weatherCode == 45 || weatherCode == 48) return Icons.foggy;
    if (weatherCode >= 51 && weatherCode <= 57) return Icons.grain_rounded;
    if (weatherCode >= 80 && weatherCode <= 82) return Icons.umbrella_rounded;
    if (weatherCode >= 95) return Icons.thunderstorm_rounded;
    return Icons.cloud_rounded;
  }

  String get formattedHour {
    final h12 = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final period = time.hour < 12 ? 'AM' : 'PM';
    return '$h12:00 $period';
  }

  String get formattedData {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[time.month - 1]} ${time.day}, ${time.year}';
  }

  String get formattedTemp => '${temperatureC.toStringAsFixed(1)}°C';
  String get formattedFeelsLike => '${feelsLikeC.toStringAsFixed(1)}°C';
  String get formattedWind => '${windSpeedKmh.toStringAsFixed(1)} km/h';
  String get formattedRain => '$rainProbability%';
  String get formattedUv => uvIndex.toStringAsFixed(1);

  List<String> get prepChecklist {
    final tips = <String>[];

    if (feelsLikeC >= 30.0) {
      tips.add(
        'Bring water and electrolytes - high heat index ($formattedFeelsLike).',
      );
    } else if (feelsLikeC <= 14.0) {
      tips.add('Wear a light layer shirt - cool feel ($formattedFeelsLike).');
    } else {
      tips.add('Breathable light wear fits $formattedFeelsLike comfortably.');
    }

    if (rainProbability >= 50 || weatherCode >= 61) {
      tips.add(
        'Pack a compact umbrella or rain jacket ($formattedRain rain chance).',
      );
    } else if (rainProbability >= 25) {
      tips.add(
        'Slight rain chance ($formattedRain) - keep a light cover nearby.',
      );
    }

    if (uvIndex >= 6.0) {
      tips.add(
        'Apply a sunscreen and wear a cap or sunglasses (UV $formattedUv).',
      );
    } else if (uvIndex >= 3.0) {
      tips.add('Moderate UV ($formattedUv) - cap or sunglasses recommended.');
    }

    if (windSpeedKmh >= 22.0) {
      tips.add(
        'Expect noticeable headwinds ($formattedWind) on open stretches.',
      );
    }

    if (time.hour < 6 || time.hour >= 18) {
      tips.add('Low daylight - wear a bright or reflective gear.');
    }

    return tips;
  }
}

class WalkTimeBucket {
  const WalkTimeBucket({required this.block, required this.slots});

  final DayBlock block;
  final List<HourlySlot> slots;

  WalkTimeBucket.forBlock(List<HourlySlot> allDaySlots, this.block)
    : slots = allDaySlots
          .where(
            (slot) =>
                slot.time.hour >= block.startHour &&
                slot.time.hour < block.endHour,
          )
          .toList();

  int get averageScore {
    if (slots.isEmpty) return 0;

    int sum = 0;
    for (final slot in slots) {
      sum += slot.comfortScore;
    }
    return (sum / slots.length).round();
  }

  Color get tierColor {
    if (averageScore >= 75) return AppConfig.scoreGreat;
    if (averageScore >= 50) return AppConfig.scoreFair;
    return AppConfig.scorePoor;
  }
}
