import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipty/core/utils/app_logger.dart';

import 'package:receipty/features/auth/models/signup_state.dart';

import 'package:receipty/features/auth/services/auth_service.dart';

class SignupNotifier
    extends Notifier<SignupState> {

  final AuthService _authService =
      AuthService();

  @override
  SignupState build() {

    return const SignupState();
  }

  /// TOGGLE PASSWORD
  void togglePasswordVisibility() {

    state = state.copyWith(

      obscurePassword:
          !state.obscurePassword,
    );
  }

  /// SIGNUP
  Future<bool> signup({

    required String name,

    required String email,

    required String password,
  }) async {

    try {

      /// LOADING START
      state = state.copyWith(
        isLoading: true,
      );

      final response =
      await _authService.signUp(

  name: name,

  email: email,

  password: password,
);
      /// USER NULL
      if (response.user == null) {

        state = state.copyWith(

          isLoading: false,

          errorMessage:
              "Signup failed",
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

  String errorMessage =
      "Signup failed";

  /// USER ALREADY EXISTS
  if (e.toString().contains(
    'User already registered',
  )) {

    errorMessage =
        "User already exists";
  }

  state = state.copyWith(

    isLoading: false,

    errorMessage:
        errorMessage,
  );

  return false;
}
  }
}

final signupProvider =
    NotifierProvider<
      SignupNotifier,
      SignupState
    >(
      SignupNotifier.new,
    );


    final signupNameControllerProvider =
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

final signupEmailControllerProvider =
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

final signupPasswordControllerProvider =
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