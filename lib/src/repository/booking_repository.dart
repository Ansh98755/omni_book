import 'package:flutter/material.dart';

import '../models/booking.dart';
import '../models/service.dart';
import '../models/time_slot.dart';

class BookingRepository {
  final int counterCount;
  final TimeOfDay openingTime;
  final TimeOfDay closingTime;
  final Duration slotInterval;
  final List<Booking> existingBookings;
  final List<Service> services;

  BookingRepository({
    required this.counterCount,
    required this.openingTime,
    required this.closingTime,
    required this.slotInterval,
    required this.existingBookings,
    required this.services,
  });

  factory BookingRepository.withMockData() {
    final today = DateTime.now();

    DateTime at(TimeOfDay t) => DateTime(
          today.year,
          today.month,
          today.day,
          t.hour,
          t.minute,
        );

    return BookingRepository(
      counterCount: 3,
      openingTime: const TimeOfDay(hour: 9, minute: 0),
      closingTime: const TimeOfDay(hour: 18, minute: 0),
      slotInterval: const Duration(minutes: 30),
      existingBookings: [
        // Counter 1: 10:00–11:00
        Booking(
          counterId: 1,
          start: at(const TimeOfDay(hour: 10, minute: 0)),
          end: at(const TimeOfDay(hour: 11, minute: 0)),
        ),
        // Counter 2: 10:30–11:30
        Booking(
          counterId: 2,
          start: at(const TimeOfDay(hour: 10, minute: 30)),
          end: at(const TimeOfDay(hour: 11, minute: 30)),
        ),
        // Counter 3: 09:00–10:30
        Booking(
          counterId: 3,
          start: at(const TimeOfDay(hour: 9, minute: 0)),
          end: at(const TimeOfDay(hour: 10, minute: 30)),
        ),
      ],
      services: const [
        Service(id: 'haircut', name: 'Haircut', durationMinutes: 30, price: 20),
        Service(id: 'color', name: 'Hair Color', durationMinutes: 60, price: 45),
        Service(id: 'spa', name: 'Hair Spa', durationMinutes: 45, price: 35),
        Service(id: 'shave', name: 'Beard Grooming', durationMinutes: 20, price: 15),
        Service(id: 'massage', name: 'Head Massage', durationMinutes: 30, price: 25),
        Service(id: 'combo', name: 'Complete Makeover', durationMinutes: 90, price: 80),
      ],
    );
  }

  List<Service> getAllServices() => services;

  Duration totalDurationForServices(List<Service> selected) {
    final minutes = selected.fold<int>(0, (sum, s) => sum + s.durationMinutes);
    return Duration(minutes: minutes);
  }

  double totalPriceForServices(List<Service> selected) {
    return selected.fold<double>(0, (sum, s) => sum + s.price);
  }

  List<TimeSlot> generateSlots(Duration requiredDuration) {
    final now = DateTime.now();
    final dayStart = DateTime(now.year, now.month, now.day, openingTime.hour, openingTime.minute);
    final dayEnd = DateTime(now.year, now.month, now.day, closingTime.hour, closingTime.minute);

    final lastPossibleStart = dayEnd.subtract(requiredDuration);
    final slots = <TimeSlot>[];

    for (var start = dayStart;
        !start.isAfter(lastPossibleStart);
        start = start.add(slotInterval)) {
      final end = start.add(requiredDuration);

      var freeCounters = 0;

      for (var counterId = 1; counterId <= counterCount; counterId++) {
        final bookingsForCounter =
            existingBookings.where((b) => b.counterId == counterId);

        final overlaps = bookingsForCounter.any(
          (b) => !(end.isAtSameMomentAs(b.start) || end.isBefore(b.start) || start.isAtSameMomentAs(b.end) || start.isAfter(b.end)),
        );

        if (!overlaps) {
          freeCounters++;
        }
      }

      final status = freeCounters == 0
          ? SlotStatus.unavailable
          : (freeCounters == counterCount
              ? SlotStatus.available
              : SlotStatus.partiallyFull);

      slots.add(
        TimeSlot(
          start: start,
          end: end,
          freeCounters: freeCounters,
          status: status,
        ),
      );
    }

    return slots;
  }

  int? findAvailableCounter(DateTime start, Duration requiredDuration) {
    final end = start.add(requiredDuration);

    for (var counterId = 1; counterId <= counterCount; counterId++) {
      final bookingsForCounter =
          existingBookings.where((b) => b.counterId == counterId);

      final overlaps = bookingsForCounter.any(
        (b) => !(end.isAtSameMomentAs(b.start) || end.isBefore(b.start) || start.isAtSameMomentAs(b.end) || start.isAfter(b.end)),
      );

      if (!overlaps) {
        return counterId;
      }
    }

    return null;
  }
}

