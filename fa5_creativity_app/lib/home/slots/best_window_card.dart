import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:fa5_creativity_app/model/walk_forecast.dart';
import 'package:flutter/material.dart';

class BestWindowCard extends StatelessWidget {
  const BestWindowCard({
    super.key,
    required this.cityName,
    required this.bestWindow,
    required this.onTap,
  });

  final String cityName;
  final BestWindow bestWindow;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    final slot = bestWindow.startSlot;

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppConfig.padMedium,
        vertical: AppConfig.padSmall,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConfig.radiusCard),
        gradient: const LinearGradient(
          colors: [AppConfig.heroGradientStart, AppConfig.heroGradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppConfig.heroGradientStart.withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppConfig.radiusCard),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsGeometry.all(AppConfig.padMedium),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Row(
                        spacing: 5,
                        children: [
                          Icon(
                            Icons.directions_run_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                          Expanded(
                            child: Text(
                              'BEST 2-HOUR WINDOW · ${cityName.toUpperCase()}',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        bestWindow.rangeLabel,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '${slot.weatherLabel} · Feels ${slot.formattedFeelsLike} · Rain ${slot.formattedRain}',
                        style: TextStyle(color: Colors.white, fontSize: 13),
                      ),
                      Text(
                        'Tap for full metrics and gear checklist ->',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(AppConfig.radiusCard),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${bestWindow.averageScore}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'SCORE',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
