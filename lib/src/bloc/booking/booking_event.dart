part of 'booking_bloc.dart';

abstract class BookingEvent extends Equatable {
  const BookingEvent();

  @override
  List<Object?> get props => [];
}

class ConfirmBooking extends BookingEvent {
  final DateTime start;
  final Duration totalDuration;
  final List<Service> selectedServices;
  final double totalPrice;

  const ConfirmBooking({
    required this.start,
    required this.totalDuration,
    required this.selectedServices,
    required this.totalPrice,
  });

  @override
  List<Object?> get props => [start, totalDuration, selectedServices, totalPrice];
}

