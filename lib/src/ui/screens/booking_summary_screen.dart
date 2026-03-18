import 'package:flutter/material.dart';

import '../../models/booking.dart';
import '../../models/service.dart';

class BookingSummaryScreen extends StatelessWidget {
  final Booking booking;
  final List<Service> selectedServices;
  final double totalPrice;

  const BookingSummaryScreen({
    super.key,
    required this.booking,
    required this.selectedServices,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    final dateString =
        '${booking.start.day}/${booking.start.month}/${booking.start.year}';
    final startTime =
        '${booking.start.hour.toString().padLeft(2, '0')}:${booking.start.minute.toString().padLeft(2, '0')}';
    final endTime =
        '${booking.end.hour.toString().padLeft(2, '0')}:${booking.end.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF020617), Color(0xFF111827)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.04),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withOpacity(0.08)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 30,
                      offset: const Offset(0, 20),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF22C55E), Color(0xFF14B8A6)],
                            ),
                          ),
                          child: const Icon(Icons.check, color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Booking Confirmed',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'You\'re all set! Here are your appointment details.',
                      style: TextStyle(
                        color: Color(0xFFCBD5F5),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildRow('Date', dateString),
                    _buildRow('Start Time', startTime),
                    _buildRow('End Time', endTime),
                    _buildRow('Counter', '#${booking.counterId}'),
                    const SizedBox(height: 12),
                    const Divider(color: Color(0xFF1F2937)),
                    const SizedBox(height: 12),
                    const Text(
                      'Selected Services',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...selectedServices.map(
                      (s) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              s.name,
                              style: const TextStyle(
                                color: Color(0xFFE5E7EB),
                              ),
                            ),
                            Text(
                              '${s.durationMinutes} mins | \$${s.price.toStringAsFixed(0)}',
                              style: const TextStyle(
                                color: Color(0xFF9CA3AF),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        'Total: \$${totalPrice.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF38BDF8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () => Navigator.of(context).pop(),
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFFFB7185),
                        ),
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Back to booking'),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF9CA3AF),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFFE5E7EB),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

