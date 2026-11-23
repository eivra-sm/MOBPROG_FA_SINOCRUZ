import 'package:fa5_creativity_app/home/slots/slot_item.dart';
import 'package:fa5_creativity_app/model/hourly_slot.dart';
import 'package:flutter/material.dart';

class SlotsList extends StatelessWidget {
  const SlotsList({super.key, required this.slots, required this.onSelectSlot});

  final List<HourlySlot> slots;
  final void Function(HourlySlot slot) onSelectSlot;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: slots.length,
      itemBuilder: (ctx, index) =>
          SlotItem(slots[index], onTap: () => onSelectSlot(slots[index])),
    );
  }
}
