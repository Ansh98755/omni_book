import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/service.dart';
import '../../models/time_slot.dart';
import '../../repository/booking_repository.dart';

part 'service_selection_event.dart';
part 'service_selection_state.dart';

class ServiceSelectionBloc
    extends Bloc<ServiceSelectionEvent, ServiceSelectionState> {
  final BookingRepository bookingRepository;

  ServiceSelectionBloc({required this.bookingRepository})
      : super(
          ServiceSelectionState(
            allServices: bookingRepository.getAllServices(),
            selectedServices: const [],
            totalDuration: const Duration(),
            totalPrice: 0,
            timeSlots: const [],
          ),
        ) {
    on<ToggleService>(_onToggleService);
    on<InitializeSelection>(_onInitialize);
  }

  void _onInitialize(
    InitializeSelection event,
    Emitter<ServiceSelectionState> emit,
  ) {
    emit(
      state.copyWith(
        allServices: bookingRepository.getAllServices(),
      ),
    );
  }

  void _onToggleService(
    ToggleService event,
    Emitter<ServiceSelectionState> emit,
  ) {
    final currentSelected = [...state.selectedServices];

    if (currentSelected.any((s) => s.id == event.service.id)) {
      currentSelected.removeWhere((s) => s.id == event.service.id);
    } else {
      currentSelected.add(event.service);
    }

    final duration = bookingRepository.totalDurationForServices(currentSelected);
    final price = bookingRepository.totalPriceForServices(currentSelected);

    final slots =
        duration.inMinutes == 0 ? <TimeSlot>[] : bookingRepository.generateSlots(duration);

    emit(
      state.copyWith(
        selectedServices: currentSelected,
        totalDuration: duration,
        totalPrice: price,
        timeSlots: slots,
      ),
    );
  }
}

