import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:fa5_creativity_app/home/chart/chart_bar.dart';
import 'package:fa5_creativity_app/model/hourly_slot.dart';
import 'package:flutter/material.dart';

class Chart extends StatelessWidget {
  const Chart(
    this.isLoading, {
    super.key,
    required this.daySlots,
    required this.timeBlocks,
  });

  final bool isLoading;
  final List<HourlySlot> daySlots;
  final List<DayBlock> timeBlocks;

  List<WalkTimeBucket> get buckets {
    List<WalkTimeBucket> tempBuckets = [];

    for (final block in timeBlocks) {
      tempBuckets.add(WalkTimeBucket.forBlock(daySlots, block));
    }
    return tempBuckets;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppConfig.padMedium,
        vertical: AppConfig.padSmall,
      ),
      padding: const EdgeInsets.symmetric(
        vertical: AppConfig.padMedium,
        horizontal: AppConfig.padSmall,
      ),
      width: double.infinity,
      height: 175,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConfig.radiusCard),
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary.withValues(alpha: 0.28),
            Theme.of(context).colorScheme.primary.withValues(alpha: 0.04),
          ],
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
        ),
      ),
      child: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Text(
                  'Comfort Score Accross the Day',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: AppConfig.padSmall),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (final bucket in buckets)
                        ChartBar(
                          fill: bucket.averageScore / 100.0,
                          barColor: bucket.tierColor,
                        ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: buckets
                      .map(
                        (bucket) => Expanded(
                          child: Column(
                            children: [
                              Text(
                                '${bucket.averageScore}',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                bucket.block.label,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
    );
  }
}
