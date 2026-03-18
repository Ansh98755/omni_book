part of 'service_selection_bloc.dart';

abstract class ServiceSelectionEvent extends Equatable {
  const ServiceSelectionEvent();

  @override
  List<Object?> get props => [];
}

class InitializeSelection extends ServiceSelectionEvent {
  const InitializeSelection();
}

class ToggleService extends ServiceSelectionEvent {
  final Service service;

  const ToggleService(this.service);

  @override
  List<Object?> get props => [service];
}

