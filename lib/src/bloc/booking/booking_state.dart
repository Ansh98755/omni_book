part of 'booking_bloc.dart';

abstract class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {
  const BookingInitial();
}

class BookingProcessing extends BookingState {
  const BookingProcessing();
}

class BookingSuccess extends BookingState {
  final Booking booking;
  final List<Service> selectedServices;
  final double totalPrice;

  const BookingSuccess({
    required this.booking,
    required this.selectedServices,
    required this.totalPrice,
  });

  @override
  List<Object?> get props => [booking, selectedServices, totalPrice];
}

class BookingFailure extends BookingState {
  final String message;

  const BookingFailure(this.message);

  @override
  List<Object?> get props => [message];
}

