import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../features/global/splash_screen.dart';
import '../features/global/onboarding_screen.dart';
import '../features/global/language_selection_screen.dart';
import '../features/global/role_selection_screen.dart';
import '../features/auth/passenger_sign_in_screen.dart';
import '../features/auth/passenger_create_account_screen.dart';
import '../features/auth/passenger_forgot_password_screen.dart';
import '../features/auth/driver_sign_in_screen.dart';
import '../features/auth/driver_registration_screen.dart';
import '../features/auth/driver_pending_review_screen.dart';
import '../features/passenger/passenger_navigator.dart';
import '../features/passenger/booking/booking_screen.dart';
import '../features/passenger/booking/schedule_screen.dart';
import '../features/passenger/booking/details_screen.dart';
import '../features/passenger/booking/payment_screen.dart';
import '../features/driver/driver_navigator.dart';
import '../features/driver/onboarding/driver_onboarding_step1.dart';
import '../features/driver/rides/driver_en_route_screen.dart';
import '../features/driver/rides/driver_trip_in_progress_screen.dart';
import '../features/driver/rides/driver_trip_complete_screen.dart';
import '../features/chat/chat_screen.dart';
import '../features/chat/interpreter_mode_screen.dart';
import '../admin/dashboard_screen.dart';
import '../admin/drivers_screen.dart';
import '../admin/passengers_screen.dart';
import '../admin/financials_screen.dart';
import '../admin/settings_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      // Global Routes
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/language-selection',
        builder: (context, state) => const LanguageSelectionScreen(),
      ),
      GoRoute(
        path: '/role-selection',
        builder: (context, state) => const RoleSelectionScreen(),
      ),
      
      // Passenger Auth Routes
      GoRoute(
        path: '/passenger/sign-in',
        builder: (context, state) => const PassengerSignInScreen(),
      ),
      GoRoute(
        path: '/passenger/create-account',
        builder: (context, state) => const PassengerCreateAccountScreen(),
      ),
      GoRoute(
        path: '/passenger/forgot-password',
        builder: (context, state) => const PassengerForgotPasswordScreen(),
      ),
      
      // Driver Auth Routes
      GoRoute(
        path: '/driver/sign-in',
        builder: (context, state) => const DriverSignInScreen(),
      ),
      GoRoute(
        path: '/driver/registration',
        builder: (context, state) => const DriverRegistrationScreen(),
      ),
      GoRoute(
        path: '/driver/pending-review',
        builder: (context, state) => const DriverPendingReviewScreen(),
      ),
      
      // Passenger App (with nested tabs)
      GoRoute(
        path: '/passenger/home',
        builder: (context, state) => const PassengerNavigator(),
      ),
      
      // Passenger Booking
      GoRoute(
        path: '/passenger/booking',
        builder: (context, state) => const BookingScreen(),
      ),
      GoRoute(
        path: '/passenger/booking/schedule',
        builder: (context, state) => ScheduleScreen(
          bookingData: state.extra as Map<String, dynamic>,
        ),
      ),
      GoRoute(
        path: '/passenger/booking/details',
        builder: (context, state) => DetailsScreen(
          bookingData: state.extra as Map<String, dynamic>,
        ),
      ),
      GoRoute(
        path: '/passenger/booking/payment',
        builder: (context, state) => PaymentScreen(
          bookingData: state.extra as Map<String, dynamic>,
        ),
      ),
      
      // Driver App (with nested tabs)
      GoRoute(
        path: '/driver/home',
        builder: (context, state) => const DriverNavigator(),
      ),
      
      // Driver Onboarding
      GoRoute(
        path: '/driver/onboarding/step1',
        builder: (context, state) => DriverOnboardingStep1(
          onNext: (data) {
            // TODO: Navigate to step 2 with data
          },
        ),
      ),
      
      // Driver Ride Management
      GoRoute(
        path: '/driver/ride/en-route',
        builder: (context, state) => const DriverEnRouteScreen(),
      ),
      GoRoute(
        path: '/driver/ride/in-progress',
        builder: (context, state) => const DriverTripInProgressScreen(),
      ),
      GoRoute(
        path: '/driver/ride/complete',
        builder: (context, state) => const DriverTripCompleteScreen(),
      ),
      
      // Chat & Translation
      GoRoute(
        path: '/chat/:conversationId',
        builder: (context, state) {
          final conversationId = state.pathParameters['conversationId']!;
          final extra = state.extra as Map<String, dynamic>?;
          return ChatScreen(
            conversationId: conversationId,
            otherUserName: extra?['otherUserName'] ?? 'User',
            otherUserRole: extra?['otherUserRole'] ?? 'passenger',
          );
        },
      ),
      GoRoute(
        path: '/interpreter-mode',
        builder: (context, state) => const InterpreterModeScreen(),
      ),
      
      // Admin Panel
      GoRoute(
        path: '/admin/dashboard',
        builder: (context, state) => const AdminDashboardScreen(),
      ),
      GoRoute(
        path: '/admin/drivers',
        builder: (context, state) => const DriversScreen(),
      ),
      GoRoute(
        path: '/admin/passengers',
        builder: (context, state) => const PassengersScreen(),
      ),
      GoRoute(
        path: '/admin/financials',
        builder: (context, state) => const FinancialsScreen(),
      ),
      GoRoute(
        path: '/admin/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
});
