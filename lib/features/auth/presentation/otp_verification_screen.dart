import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:receipty/common/widgets/app_button.dart';
import 'package:receipty/common/widgets/app_snackbar.dart';
import 'package:receipty/common/widgets/otp_input.dart';
import 'package:receipty/common/widgets/security_info_row.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/features/auth/provider/otp_provider.dart';

class OtpVerificationScreen extends ConsumerWidget {
  const OtpVerificationScreen({super.key , required this.email});
  final String email;
  @override
  Widget build(BuildContext context, WidgetRef ref) {

final otpState =
    ref.watch(
      otpProvider,
    );
    final otpNotifier =
    ref.read(
      otpProvider.notifier,
    );
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      /// ICON
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AppColors.inputFill,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.verified_user,
                          size: 36,
                          color: AppColors.primary,
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// TITLE
                      const Text(
                        "Verify your account",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 8),

                      /// SUBTITLE
                      const Text(
                        "We've sent a 6-digit code to your email address. Please enter it below to verify your account.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// LABEL
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "VERIFICATION CODE",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      /// OTP INPUT
OtpInput(
  controllers:
      otpNotifier.controllers,

  focusNodes:
      otpNotifier.focusNodes,

  onChanged:
      otpNotifier.onChanged,
),
                      const SizedBox(height: 24),

                      /// BUTTON
               AppButton(

  text: "Verify Code",

  onPressed: () async {

    final success =
        await ref
            .read(
              otpProvider.notifier,
            )
            .verifyOtp(

          email: email,
        );

    if (success && context.mounted) {

      AppSnackbar.show(

        context: context,

        message:
            'Account created successfully',
      );

      context.go('/login');
    }
  },
),

                      const SizedBox(height: 16),

                      /// RESEND
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Didn't receive the code?",
                            style: TextStyle(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        otpState.canResend

    ? TextButton(

        onPressed: () async {

          await ref
              .read(
                otpProvider.notifier,
              )
              .resendOtp(email);

          if (context.mounted) {

            ScaffoldMessenger.of(context)
                .showSnackBar(

              const SnackBar(
                content: Text(
                  'OTP resent',
                ),
              ),
            );
          }
        },

        child: const Text(
          "Resend Code",
          style: TextStyle(
            color: AppColors.primary,
          ),
        ),
      )

    : Text(

        "Resend in ${otpState.resendSeconds}s",

        style: const TextStyle(
          color: AppColors.textSecondary,
        ),
      ),
                        ],
                      ),

                      /// BACK
                      TextButton(
                        onPressed: () {
                          context.pop();
                        },
                        child: const Text(
                          "← Back to Login",
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// SECURITY
                      const SecurityInfoRow(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}