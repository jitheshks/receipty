import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:receipty/core/utils/app_logger.dart';

import 'package:receipty/core/utils/password_validator.dart';

import 'package:receipty/features/auth/models/change_password_state.dart';

import 'package:receipty/features/auth/services/auth_service.dart';

class ChangePasswordNotifier
    extends Notifier<ChangePasswordState> {

  final AuthService _authService =
      AuthService();

  @override
  ChangePasswordState build() {

    return const ChangePasswordState();
  }

  /// TOGGLE CURRENT PASSWORD
  void toggleCurrentPassword() {

    state = state.copyWith(

      obscureCurrentPassword:
          !state.obscureCurrentPassword,
    );

    AppLogger.info(
      'Current password visibility changed',
    );
  }

  /// TOGGLE NEW PASSWORD
  void toggleNewPassword() {

    state = state.copyWith(

      obscureNewPassword:
          !state.obscureNewPassword,
    );

    AppLogger.info(
      'New password visibility changed',
    );
  }

  /// TOGGLE CONFIRM PASSWORD
  void toggleConfirmPassword() {

    state = state.copyWith(

      obscureConfirmPassword:
          !state.obscureConfirmPassword,
    );

    AppLogger.info(
      'Confirm password visibility changed',
    );
  }

  /// CHANGE PASSWORD
  Future<bool> changePassword({

    required String currentPassword,

    required String newPassword,

    required String confirmPassword,
  }) async {

    try {

      AppLogger.info(
        'Starting password change',
      );

      /// START LOADING
      state = state.copyWith(
        isLoading: true,
      );

      /// PASSWORD MATCH VALIDATION
      if (newPassword !=
          confirmPassword) {

        AppLogger.info(
          'Passwords do not match',
        );

        state = state.copyWith(
          isLoading: false,
        );

        return false;
      }

      /// PASSWORD VALIDATION
      if (!PasswordValidator
          .isValid(newPassword)) {

        AppLogger.info(
          'Password validation failed',
        );

        state = state.copyWith(
          isLoading: false,
        );

        return false;
      }
AppLogger.info(
  'Password validation passed',
);

AppLogger.info(
  'Current password field provided',
);

AppLogger.info(
  'Sending password update request to Supabase',
);
      /// UPDATE PASSWORD
      await _authService
          .changePassword(

        newPassword:
            newPassword,
      );
AppLogger.info(
  'Supabase password update completed',
);
      AppLogger.info(
        'Password updated successfully',
      );

      /// STOP LOADING
      state = state.copyWith(
        isLoading: false,
      );

      return true;

    } catch (e, stackTrace) {

      AppLogger.error(
        e,
        stackTrace,
      );

      /// STOP LOADING
      state = state.copyWith(
        isLoading: false,
      );

      return false;
    }
  }
}

final changePasswordProvider =
    NotifierProvider<
      ChangePasswordNotifier,
      ChangePasswordState
    >(
      ChangePasswordNotifier.new,
    );

/// CURRENT PASSWORD CONTROLLER
final currentPasswordControllerProvider =
    Provider.autoDispose(

  (ref) {

    final controller =
        TextEditingController();

    ref.onDispose(
      controller.dispose,
    );

    return controller;
  },
);

/// NEW PASSWORD CONTROLLER
final newPasswordControllerProvider =
    Provider.autoDispose(

  (ref) {

    final controller =
        TextEditingController();

    ref.onDispose(
      controller.dispose,
    );

    return controller;
  },
);

/// CONFIRM PASSWORD CONTROLLER
final confirmPasswordControllerProvider =
    Provider.autoDispose(

  (ref) {

    final controller =
        TextEditingController();

    ref.onDispose(
      controller.dispose,
    );

    return controller;
  },
);