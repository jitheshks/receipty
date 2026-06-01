import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:receipty/core/utils/app_logger.dart';

import 'package:receipty/features/auth/models/login_state.dart';

import 'package:receipty/features/auth/services/auth_service.dart';

class LoginNotifier
    extends Notifier<LoginState> {

  final AuthService _authService =
      AuthService();

  @override
  LoginState build() {

    return const LoginState();
  }

  /// TOGGLE PASSWORD
  void togglePasswordVisibility() {

    state = state.copyWith(

      obscurePassword:
          !state.obscurePassword,
    );
  }

  /// LOGIN
  Future<bool> login({

    required String email,

    required String password,
  }) async {

    try {

      /// LOADING START
      state = state.copyWith(
        isLoading: true,
      );

      final response =
          await _authService.login(

        email: email,

        password: password,
      );

      /// LOGIN FAILED
      if (response.user == null) {

        state = state.copyWith(

          isLoading: false,

          errorMessage:
              "Login failed",
        );

        return false;
      }

      /// SUCCESS
      state = state.copyWith(
        isLoading: false,
      );

      return true;

    } catch (e, stackTrace) {

      AppLogger.error(
        e,
        stackTrace,
      );

      state = state.copyWith(

        isLoading: false,

        errorMessage:
            e.toString(),
      );

      return false;
    }
  }
}

final loginProvider =
    NotifierProvider<
      LoginNotifier,
      LoginState
    >(
      LoginNotifier.new,
    );

/// CONTROLLERS
final loginEmailControllerProvider =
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

final loginPasswordControllerProvider =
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