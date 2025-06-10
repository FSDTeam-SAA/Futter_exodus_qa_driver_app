import 'package:exodus_diver/core/routes/transitions/fade_route.dart';
import 'package:exodus_diver/core/routes/transitions/slide_left.dart';
import 'package:exodus_diver/core/routes/transitions/slide_up.dart';
import 'package:exodus_diver/presentation/screens/app/about_app.dart';
import 'package:exodus_diver/presentation/screens/app/privacy_policy.dart';
import 'package:exodus_diver/presentation/screens/app/terms_condition.dart';
import 'package:exodus_diver/presentation/screens/auth/screens/login_screen.dart';
import 'package:exodus_diver/presentation/screens/auth/screens/security_code.dart';
import 'package:exodus_diver/presentation/screens/book_a_ride/screens/book_a_ride_screen.dart';
import 'package:exodus_diver/presentation/screens/book_a_ride/screens/reserve_bus_screen.dart';
import 'package:exodus_diver/presentation/screens/bot/screens/bottom_navbar.dart';
import 'package:exodus_diver/presentation/screens/driver/home/screens/driver_home_screen.dart';
import 'package:exodus_diver/presentation/screens/driver/home/screens/trip_details_screen.dart';
import 'package:exodus_diver/presentation/screens/driver/scan/screens/scanner_screen.dart';
import 'package:exodus_diver/presentation/screens/home/screens/home_screen.dart';
import 'package:exodus_diver/presentation/screens/home/screens/ride_details_screen.dart';
import 'package:exodus_diver/presentation/screens/notification/screens/notification_screen.dart';
import 'package:exodus_diver/presentation/screens/profile/screens/ride_history_screen.dart';
import 'package:exodus_diver/presentation/screens/profile/screens/user_profile_screen.dart';
import 'package:exodus_diver/presentation/screens/splash/screens/splash_screen.dart';
import 'package:exodus_diver/presentation/screens/subscriptions/screens/subscriptions.dart';
import 'package:flutter/material.dart';
import '../../presentation/screens/auth/screens/create_new_password.dart';
import '../../presentation/screens/auth/screens/forgot_password.dart';
import 'app_routes.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final args = settings.arguments;

    switch (settings.name) {
      /// [Authentication Screens]
      case AppRoutes.splash:
        return SlideLeftTransition(page: SplashScreen());
      case AppRoutes.login:
        return SlideLeftTransition(page: LoginScreen());
      // case AppRoutes.signup:
      //   return SlideLeftTransition(page: SignupScreen());
      case AppRoutes.forgatePassword:
        return SlideLeftTransition(page: ForgotPasswordScreen());
      case AppRoutes.codeVerify:
        final args = settings.arguments as Map<String, dynamic>?;
        return SlideLeftTransition(
          page: SecurityCodeScreen(
            email: args?['email'],
            fromLogin: args?['fromLogin'] ?? false,
          ),
        );
      case AppRoutes.changePassword:
        return SlideLeftTransition(page: CreateNewPasswordScreen());

      /// [App Bottom Navbar]
      case AppRoutes.bottomNavbar:
        return FadeRoute(page: BottomNavbar());

      /// [Home Screens]
      case AppRoutes.home:
        return FadeRoute(page: HomeScreen());
      case AppRoutes.rideDetails:
        return SlideLeftTransition(
          page: RideDetailsScreen(
            tickets:
                args != null ? (args as Map<String, dynamic>)['Tickets'] : null,
          ),
        );

      case AppRoutes.notification:
        return SlideLeftTransition(page: NotificationScreen());

      /// [Book a Ride]
      case AppRoutes.bookARide:
        return FadeRoute(page: BookARideScreen());
      case AppRoutes.reserveBus:
        return SlideLeftTransition(page: ReserveBusScreen());

      /// [Subscriptions]
      case AppRoutes.subscription:
        return FadeRoute(page: SubscriptionScreen());

      /// [User Profile]
      case AppRoutes.userProfile:
        return FadeRoute(page: UserProfileScreen());
      case AppRoutes.rideHistory:
        return SlideLeftTransition(page: RideHistoryScreen());
      // case AppRoutes.changePassword:
      //   return SlideLeftTransition(page: CreateNewPasswordScreen());

      /// [About], [Privacy], [Terms] screens
      case AppRoutes.aboutApp:
        return SlideLeftTransition(page: AboutApp());
      case AppRoutes.privacyPolicy:
        return SlideLeftTransition(page: PrivacyPolicy());
      case AppRoutes.termsAndCondition:
        return SlideLeftTransition(page: TermsCondition());

      /// [Driver Routes]
      ///
      case AppRoutes.driverHome:
        return SlideLeftTransition(page: DriverHomeScreen());
      case AppRoutes.tripDetails:
        final args = settings.arguments as Map<String, dynamic>?;
        return SlideLeftTransition(
          page: TripDetailsScreen(
            tripDetails: args?['tripDetails'],
            schedule: args?['schedule'],
          ),
        );

      // QRScannerScreen

      case AppRoutes.scanPassenger:
        return SlideUpTransition(page: QRScannerScreen());

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(body: Center(child: Text('Route not found'))),
    );
  }
}
