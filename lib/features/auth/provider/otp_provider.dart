import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:receipty/core/utils/app_logger.dart';

import 'package:receipty/features/auth/models/otp_state.dart';

import 'package:receipty/features/auth/services/auth_service.dart';

class OtpNotifier
    extends Notifier<OtpState> {

  final AuthService _authService =
      AuthService();

  Timer? _timer;

  late final List<TextEditingController>
      controllers;

  late final List<FocusNode>
      focusNodes;

  @override
  OtpState build() {

    controllers = List.generate(
      6,
      (_) => TextEditingController(),
    );

    focusNodes = List.generate(
      6,
      (_) => FocusNode(),
    );

    final initialState =
        const OtpState();

    Future.microtask(
      _startResendTimer,
    );

    /// DISPOSE
    ref.onDispose(() {

      _timer?.cancel();

      for (final controller
          in controllers) {

        controller.dispose();
      }

      for (final focus
          in focusNodes) {

        focus.dispose();
      }
    });

    return initialState;
  }

  /// OTP FIELD CHANGE
  void onChanged(
    String value,
    int index,
  ) {

    if (value.isNotEmpty) {

      if (index <
          controllers.length - 1) {

        focusNodes[index + 1]
            .requestFocus();
      }

    } else {

      if (index > 0) {

        focusNodes[index - 1]
            .requestFocus();
      }
    }
  }

  /// GET OTP
  String getOtp() {

    return controllers
        .map((e) => e.text)
        .join();
  }

  /// VERIFY OTP
/// VERIFY OTP
Future<bool> verifyOtp({

  required String email,
}) async {

  try {

    /// LOADING START
    state = state.copyWith(
      isLoading: true,
    );

    final token =
        getOtp();

    final response =
        await _authService.verifyOtp(

      email: email,

      token: token,
    );

    AppLogger.info(
      response.user,
    );

    AppLogger.info(
      response.session,
    );

    /// LOADING STOP
    state = state.copyWith(
      isLoading: false,
    );

    return response.user != null &&
           response.session != null;

  } catch (e, stackTrace) {

    AppLogger.error(
      e,
      stackTrace,
    );

    state = state.copyWith(
      isLoading: false,
    );

    return false;
  }
}

  /// START TIMER
  void _startResendTimer() {

    state = state.copyWith(

      resendSeconds: 60,

      canResend: false,
    );

    _timer?.cancel();

    _timer = Timer.periodic(

      const Duration(seconds: 1),

      (timer) {

        if (state.resendSeconds == 0) {

          timer.cancel();

          state = state.copyWith(
            canResend: true,
          );

        } else {

          state = state.copyWith(

            resendSeconds:
                state.resendSeconds - 1,
          );
        }
      },
    );
  }

  /// RESEND OTP
  Future<void> resendOtp(
    String email,
  ) async {

    try {

      if (!state.canResend) {
        return;
      }

      await _authService.resendOtp(
        email: email,
      );

      _startResendTimer();

    } catch (e, stackTrace) {

      AppLogger.error(
        e,
        stackTrace,
      );
    }
  }
}

final otpProvider =
    NotifierProvider<
      OtpNotifier,
      OtpState
    >(
      OtpNotifier.new,
    );