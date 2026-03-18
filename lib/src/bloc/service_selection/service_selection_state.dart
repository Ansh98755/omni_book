part of 'service_selection_bloc.dart';

class ServiceSelectionState extends Equatable {
  final List<Service> allServices;
  final List<Service> selectedServices;
  final Duration totalDuration;
  final double totalPrice;
  final List<TimeSlot> timeSlots;

  const ServiceSelectionState({
    required this.allServices,
    required this.selectedServices,
    required this.totalDuration,
    required this.totalPrice,
    required this.timeSlots,
  });

  ServiceSelectionState copyWith({
    List<Service>? allServices,
    List<Service>? selectedServices,
    Duration? totalDuration,
    double? totalPrice,
    List<TimeSlot>? timeSlots,
  }) {
    return ServiceSelectionState(
      allServices: allServices ?? this.allServices,
      selectedServices: selectedServices ?? this.selectedServices,
      totalDuration: totalDuration ?? this.totalDuration,
      totalPrice: totalPrice ?? this.totalPrice,
      timeSlots: timeSlots ?? this.timeSlots,
    );
  }

  @override
  List<Object?> get props =>
      [allServices, selectedServices, totalDuration, totalPrice, timeSlots];
}

