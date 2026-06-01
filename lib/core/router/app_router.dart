import 'package:go_router/go_router.dart';
import 'package:receipty/common/models/receipt_model.dart';
import 'package:receipty/features/auth/presentation/change_password_screen.dart';

import 'package:receipty/features/auth/presentation/forgot_password_screen.dart';
import 'package:receipty/features/auth/presentation/login_screen.dart';
import 'package:receipty/features/auth/presentation/otp_verification_screen.dart';
import 'package:receipty/features/auth/presentation/signup_screen.dart';

import 'package:receipty/features/main/presentation/main_screen.dart';
import 'package:receipty/features/profile/presentation/edit_profile_screen.dart';
import 'package:receipty/features/receipt_form/presentation/edit_receipt_screen.dart';

import 'package:receipty/features/splash/presentation/splash_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',

    routes: [
      /// SPLASH
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),

      /// LOGIN
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),

      /// SIGNUP
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => const SignupScreen(),
      ),

      /// FORGOT PASSWORD
      GoRoute(
        path: '/forgot-password',
        name: 'forgotPassword',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      /// CHANGE PASSWORD
      GoRoute(
        path: '/change-password',

        name: 'changePassword',

        builder: (context, state) => const ChangePasswordScreen(),
      ),

      /// OTP
      GoRoute(
        path: '/otp',
        name: 'otp',
        builder: (context, state) {
          final email = state.extra as String;

          return OtpVerificationScreen(email: email);
        },
      ),

      /// MAIN SCREEN
      GoRoute(
        path: '/main',
        name: 'main',
        builder: (context, state) => const MainScreen(),
      ),

      /// EDIT RECEIPT
      GoRoute(
        path: '/edit-receipt',
        name: 'editReceipt',

        builder: (context, state) {
          final receipt = state.extra as ReceiptModel;

          return EditReceiptScreen(receipt: receipt);
        },
      ),

      /// EDIT PROFILE
      GoRoute(
        path: '/editProfile',
        name: 'editProfile',

        builder: (context, state) => EditProfileScreen(),
      ),
    ],
  );
}
