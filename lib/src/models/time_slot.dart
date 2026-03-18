enum SlotStatus { available, partiallyFull, unavailable }

class TimeSlot {
  final DateTime start;
  final DateTime end;
  final int freeCounters;
  final SlotStatus status;

  const TimeSlot({
    required this.start,
    required this.end,
    required this.freeCounters,
    required this.status,
  });
}

