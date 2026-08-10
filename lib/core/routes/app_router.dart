import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/register_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/doctors/presentation/doctors_screen.dart';
import '../../features/doctors/presentation/doctor_detail_screen.dart';
import '../../features/appointments/presentation/appointments_screen.dart';
import '../../features/queue/presentation/queue_screen.dart';
import '../../features/records/presentation/records_screen.dart';
import '../../features/prescriptions/presentation/prescriptions_screen.dart';
import '../../features/labs/presentation/lab_results_screen.dart';
import '../../features/payments/presentation/payments_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/contact/presentation/contact_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/doctors',
        builder: (context, state) => const DoctorsScreen(),
      ),
      GoRoute(
        path: '/doctors/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return DoctorDetailScreen(doctorId: id);
        },
      ),
      GoRoute(
        path: '/appointments',
        builder: (context, state) => const AppointmentsScreen(),
      ),
      GoRoute(
        path: '/queue',
        builder: (context, state) => const QueueScreen(),
      ),
      GoRoute(
        path: '/records',
        builder: (context, state) => const RecordsScreen(),
      ),
      GoRoute(
        path: '/prescriptions',
        builder: (context, state) => const PrescriptionsScreen(),
      ),
      GoRoute(
        path: '/labs',
        builder: (context, state) => const LabResultsScreen(),
      ),
      GoRoute(
        path: '/payments',
        builder: (context, state) => const PaymentsScreen(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/contact',
        builder: (context, state) => const ContactScreen(),
      ),
    ],
  );
}
