import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:fa5_creativity_app/detail/metric_tile.dart';
import 'package:fa5_creativity_app/model/city_location.dart';
import 'package:fa5_creativity_app/model/hourly_slot.dart';
import 'package:flutter/material.dart';

class SlotDetailScreen extends StatelessWidget {
  const SlotDetailScreen({
    super.key,
    required this.location,
    required this.slot,
  });

  final CityLocation location;
  final HourlySlot slot;

  @override
  Widget build(BuildContext context) {
    final checklist = slot.prepChecklist;

    return Scaffold(
      appBar: AppBar(title: Text('${location.name} · ${slot.formattedHour}')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: AppConfig.padLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: EdgeInsets.all(AppConfig.padLarge),
                  child: Row(
                    children: [
                      TweenAnimationBuilder<double>(
                        tween: Tween(
                          begin: 0.0,
                          end: slot.comfortScore / 100.0,
                        ),
                        duration: const Duration(milliseconds: 700),
                        curve: Curves.easeOutCubic,
                        builder: (ctx, value, _) {
                          return SizedBox(
                            width: 72,
                            height: 72,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                CircularProgressIndicator(
                                  value: value,
                                  strokeWidth: 7,
                                  backgroundColor: slot.verdictColor.withValues(
                                    alpha: 0.18,
                                  ),
                                  color: slot.verdictColor,
                                  strokeCap: StrokeCap.round,
                                ),
                                Center(
                                  child: Text(
                                    '${(value * 100).round()}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          fontSize: 22,
                                          color: slot.verdictColor,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                      SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            Text(
                              slot.verdictLabel,
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    fontSize: 22,
                                    color: slot.verdictColor,
                                  ),
                            ),
                            Text(
                              '${slot.formattedData} · ${slot.weatherLabel}',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              location.fullLabel,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppConfig.padMedium,
                  vertical: AppConfig.padSmall,
                ),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.45,
                  children: [
                    MetricTile(
                      icon: Icons.thermostat,
                      label: 'Temperature',
                      value: slot.formattedTemp,
                    ),
                    MetricTile(
                      icon: Icons.device_thermostat,
                      label: 'Feels Like',
                      value: slot.formattedFeelsLike,
                    ),
                    MetricTile(
                      icon: Icons.umbrella,
                      label: 'Rain Chance',
                      value: slot.formattedRain,
                    ),
                    MetricTile(
                      icon: Icons.air,
                      label: 'Wind Speed',
                      value: slot.formattedWind,
                    ),
                    MetricTile(
                      icon: Icons.wb_sunny_outlined,
                      label: 'UV Index',
                      value: slot.formattedUv,
                    ),
                    MetricTile(
                      icon: Icons.water_drop_outlined,
                      label: 'Humidity',
                      value: '${slot.humidityPercent}%',
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppConfig.padMedium,
                  AppConfig.padMedium,
                  AppConfig.padMedium,
                  AppConfig.padSmall,
                ),
                child: Text(
                  'Run and Commute Prep Checklist',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Card(
                child: Padding(
                  padding: EdgeInsets.all(AppConfig.padMedium),
                  child: Column(
                    spacing: 10,
                    children: checklist.map((tip) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            size: 20,
                            color: Theme.of(context)
                                .colorScheme
                                .onSecondaryContainer,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              tip,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
