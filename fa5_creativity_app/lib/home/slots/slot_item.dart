import 'package:fa5_creativity_app/config/app_config.dart';
import 'package:fa5_creativity_app/model/hourly_slot.dart';
import 'package:flutter/material.dart';

class SlotItem extends StatelessWidget {
  const SlotItem(this.slot, {super.key, required this.onTap});

  final HourlySlot slot;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppConfig.radiusCard),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5,
            children: [
              Row(
                children: [
                  Icon(
                    slot.weatherIcon,
                    size: 22,
                    color: Theme.of(context).colorScheme.onSecondaryContainer,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${slot.formattedHour} · ${slot.weatherLabel}',
                      style: Theme.of(context).textTheme.titleLarge!
                          .copyWith(fontSize: 18),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    '${slot.formattedTemp} · Rain ${slot.formattedRain} · ${slot.formattedWind}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  Row(
                    spacing: 5,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: slot.verdictColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      Text(
                        '${slot.comfortScore}',
                        style: Theme.of(context).textTheme.titleMedium!
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
