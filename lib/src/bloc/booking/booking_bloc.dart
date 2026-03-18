import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/booking.dart';
import '../../models/service.dart';
import '../../repository/booking_repository.dart';

part 'booking_event.dart';
part 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final BookingRepository bookingRepository;

  BookingBloc({required this.bookingRepository})
      : super(const BookingInitial()) {
    on<ConfirmBooking>(_onConfirmBooking);
  }

  void _onConfirmBooking(
    ConfirmBooking event,
    Emitter<BookingState> emit,
  ) {
    emit(const BookingProcessing());

    final counterId = bookingRepository.findAvailableCounter(
      event.start,
      event.totalDuration,
    );

    if (counterId == null) {
      emit(const BookingFailure('No counter available for this slot.'));
      return;
    }

    final booking = Booking(
      counterId: counterId,
      start: event.start,
      end: event.start.add(event.totalDuration),
    );

    emit(
      BookingSuccess(
        booking: booking,
        selectedServices: event.selectedServices,
        totalPrice: event.totalPrice,
      ),
    );
  }
}

