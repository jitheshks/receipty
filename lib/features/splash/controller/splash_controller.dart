import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:receipty/features/auth/services/auth_service.dart';

import 'package:receipty/features/profile/services/profile_service.dart';

enum SplashRoute {

  login,

  editProfile,

  main,
}

final splashProvider =
    FutureProvider<SplashRoute>(

  (ref) async {

    await Future.delayed(
      const Duration(seconds: 2),
    );

    final authService =
        AuthService();

    final user =
        authService.currentUser;

    /// NOT LOGGED IN
    if (user == null) {

      return SplashRoute.login;
    }

    final profile =
        await ProfileService()
            .getProfile();

    /// PROFILE NOT CREATED
    if (profile == null) {

      return SplashRoute.editProfile;
    }

    /// USER + PROFILE EXISTS
    return SplashRoute.main;
  },
);