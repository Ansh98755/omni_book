import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/booking/booking_bloc.dart';
import 'bloc/service_selection/service_selection_bloc.dart';
import 'repository/booking_repository.dart';
import 'ui/screens/booking_flow_screen.dart';

class OmniBookApp extends StatelessWidget {
  const OmniBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingRepository = BookingRepository.withMockData();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ServiceSelectionBloc(bookingRepository: bookingRepository),
        ),
        BlocProvider(
          create: (_) => BookingBloc(bookingRepository: bookingRepository),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'OmniBook',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF5C6BC0),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color(0xFF0F172A),
          textTheme: const TextTheme(
            headlineMedium: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            bodyMedium: TextStyle(
              color: Color(0xFFE2E8F0),
            ),
          ),
        ),
        home: const BookingFlowScreen(),
      ),
    );
  }
}

