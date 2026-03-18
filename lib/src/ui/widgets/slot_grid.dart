import 'package:flutter/material.dart';

import '../../models/time_slot.dart';

class SlotGrid extends StatelessWidget {
  final List<TimeSlot> slots;
  final DateTime? selectedStart;
  final ValueChanged<TimeSlot> onSelected;

  const SlotGrid({
    super.key,
    required this.slots,
    required this.onSelected,
    required this.selectedStart,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        // Slightly taller cards for clearer content.
        childAspectRatio: 2.0,
      ),
      itemCount: slots.length,
      itemBuilder: (context, index) {
        final slot = slots[index];
        final isSelected = selectedStart != null &&
            selectedStart!.isAtSameMomentAs(slot.start);

        final timeLabel =
            '${slot.start.hour.toString().padLeft(2, '0')}:${slot.start.minute.toString().padLeft(2, '0')}';

        Color bgColor;
        Color textColor;
        bool enabled = slot.freeCounters > 0;

        if (!enabled) {
          bgColor = const Color(0xFF111827);
          textColor = const Color(0xFF6B7280);
        } else if (isSelected) {
          bgColor = const Color(0xFF22C55E);
          textColor = Colors.white;
        } else if (slot.status == SlotStatus.available) {
          bgColor = const Color(0xFF1E293B);
          textColor = const Color(0xFFE5E7EB);
        } else {
          bgColor = const Color(0xFFFBBF24);
          textColor = const Color(0xFF111827);
        }

        return AnimatedOpacity(
          duration: const Duration(milliseconds: 250),
          opacity: enabled ? 1 : 0.4,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: bgColor,
              // Slightly smaller corner radius as requested.
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected
                    ? Colors.white
                    : Colors.white.withOpacity(0.08),
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: enabled ? () => onSelected(slot) : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        timeLabel,
                        style: TextStyle(
                          color: textColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        slot.freeCounters == 0
                            ? 'Full'
                            : '${slot.freeCounters} spot${slot.freeCounters > 1 ? 's' : ''} left',
                        style: TextStyle(
                          fontSize: 12,
                          color: enabled
                              ? (isSelected
                                  ? Colors.white.withOpacity(0.9)
                                  : textColor.withOpacity(0.85))
                              : const Color(0xFF64748B),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

