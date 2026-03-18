import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/booking/booking_bloc.dart';
import '../../bloc/service_selection/service_selection_bloc.dart';
import '../../models/time_slot.dart';
import '../widgets/service_card.dart';
import '../widgets/slot_grid.dart';
import 'booking_summary_screen.dart';

class BookingFlowScreen extends StatefulWidget {
  const BookingFlowScreen({super.key});

  @override
  State<BookingFlowScreen> createState() => _BookingFlowScreenState();
}

class _BookingFlowScreenState extends State<BookingFlowScreen>
    with SingleTickerProviderStateMixin {
  DateTime? selectedStart;

  @override
  void initState() {
    super.initState();
    context.read<ServiceSelectionBloc>().add(const InitializeSelection());
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 700;

    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: isWide
                    ? _buildWideLayout(context)
                    : _buildNarrowLayout(context),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildWideLayout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: _buildServicePanel(context),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 6,
            child: _buildSlotPanel(context),
          ),
        ],
      ),
    );
  }

  Widget _buildNarrowLayout(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildServicePanel(context),
          const SizedBox(height: 16),
          _buildSlotPanel(context),
        ],
      ),
    );
  }

  Widget _buildServicePanel(BuildContext context) {
    return BlocBuilder<ServiceSelectionBloc, ServiceSelectionState>(
      builder: (context, state) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.04),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.06)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 24,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFFEC4899)],
                      ),
                    ),
                    child: const Icon(Icons.schedule, color: Colors.white),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'OmniBook',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Select one or more services to build your custom session.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: state.allServices
                    .map(
                      (service) => ServiceCard(
                        service: service,
                        isSelected: state.selectedServices
                            .any((s) => s.id == service.id),
                        onTap: () {
                          context
                              .read<ServiceSelectionBloc>()
                              .add(ToggleService(service));
                        },
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 16),
              TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  begin: 0,
                  end: state.totalPrice,
                ),
                duration: const Duration(milliseconds: 300),
                builder: (context, value, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Duration',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Colors.white70,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              state.totalDuration.inMinutes == 0
                                  ? '--'
                                  : '${state.totalDuration.inMinutes} mins',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(fontSize: 20),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Total Price',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Colors.white70,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '\$${value.toStringAsFixed(0)}',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineMedium
                                  ?.copyWith(
                                    fontSize: 22,
                                    color: const Color(0xFF38BDF8),
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSlotPanel(BuildContext context) {
    return BlocConsumer<BookingBloc, BookingState>(
      listener: (context, bookingState) {
        if (bookingState is BookingSuccess) {
          Navigator.of(context).push(
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 450),
              pageBuilder: (_, animation, __) => FadeTransition(
                opacity: animation,
                child: BookingSummaryScreen(
                  booking: bookingState.booking,
                  selectedServices: bookingState.selectedServices,
                  totalPrice: bookingState.totalPrice,
                ),
              ),
            ),
          );
        } else if (bookingState is BookingFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(bookingState.message),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      builder: (context, bookingState) {
        return BlocBuilder<ServiceSelectionBloc, ServiceSelectionState>(
          builder: (context, selectionState) {
            final hasSelection =
                selectionState.totalDuration.inMinutes > 0 &&
                    selectionState.timeSlots.isNotEmpty;

            return AnimatedContainer(
              duration: const Duration(milliseconds: 350),
              curve: Curves.easeOutCubic,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.03),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white.withOpacity(0.04)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'Select a Time Slot',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 250),
                        opacity: hasSelection ? 1 : 0.4,
                        child: Row(
                          children: [
                            _buildLegendDot(
                              color: const Color(0xFF4ADE80),
                              label: 'Available',
                            ),
                            const SizedBox(width: 8),
                            _buildLegendDot(
                              color: const Color(0xFFFACC15),
                              label: 'Limited',
                            ),
                            const SizedBox(width: 8),
                            _buildLegendDot(
                              color: const Color(0xFF64748B),
                              label: 'Full',
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (!hasSelection)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Text(
                          'Pick at least one service to see real-time availability.',
                          style: TextStyle(
                            color: Color(0xFF94A3B8),
                          ),
                        ),
                      ),
                    )
                  else
                    SizedBox(
                      // Slightly taller section so slot cards have room.
                      height: 320,
                      child: SlotGrid(
                        slots: selectionState.timeSlots,
                        onSelected: (TimeSlot slot) {
                          setState(() {
                            selectedStart = slot.start;
                          });
                        },
                        selectedStart: selectedStart,
                      ),
                    ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton.icon(
                      onPressed: hasSelection &&
                              selectedStart != null &&
                              bookingState is! BookingProcessing
                          ? () {
                              context.read<BookingBloc>().add(
                                    ConfirmBooking(
                                      start: selectedStart!,
                                      totalDuration:
                                          selectionState.totalDuration,
                                      selectedServices:
                                          selectionState.selectedServices,
                                      totalPrice: selectionState.totalPrice,
                                    ),
                                  );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 14,
                        ),
                        backgroundColor: const Color(0xFF22C55E),
                        disabledBackgroundColor: const Color(0xFF1E293B),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      icon: bookingState is BookingProcessing
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : const Icon(Icons.check_circle_outline),
                      label: Text(
                        bookingState is BookingProcessing
                            ? 'Booking...'
                            : 'Confirm Booking',
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildLegendDot({required Color color, required String label}) {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFFCBD5F5),
          ),
        )
      ],
    );
  }
}

