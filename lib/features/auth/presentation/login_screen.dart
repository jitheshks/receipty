import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:receipty/common/widgets/app_button.dart';
import 'package:receipty/common/widgets/app_logo.dart';
import 'package:receipty/common/widgets/app_text_field.dart';
import 'package:receipty/common/widgets/security_info_row.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/features/auth/provider/login_provider.dart';
import 'package:receipty/features/profile/provider/profile_provider.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
final loginState =
    ref.watch(
      loginProvider,
    );   final emailController =
    ref.watch(
      loginEmailControllerProvider,
    );

final passwordController =
    ref.watch(
      loginPasswordControllerProvider,
    ); return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 10),

              /// LOGO
              const AppLogo(),

              const SizedBox(height: 16),

              /// TITLE
              const Text(
                "Receipty",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),

              const SizedBox(height: 8),

              /// SUBTITLE
              const Text(
                "Upload receipts. Track expenses. Stay in control.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 32),

              /// FORM CARD
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.inputFill),
                ),
                child: Column(
                  children: [
                    /// EMAIL
                   AppTextField(
                      label: "EMAIL ADDRESS",
                      hint: "name@company.com",
                      controller: emailController,
                    ),

                    const SizedBox(height: 20),

                    /// PASSWORD
                    AppTextField(
                      label: "PASSWORD",
                      hint: "••••••••",
isPassword:
    loginState.obscurePassword,                      suffixIcon: IconButton(
                        onPressed: () {
                          ref
                              .read(loginProvider.notifier)
                              .togglePasswordVisibility();
                        },

                        icon: Icon(
                          loginState.obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),

                      controller: passwordController,
                    ),

                    const SizedBox(height: 8),

                    /// FORGOT PASSWORD
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          context.pushNamed('forgotPassword');
                        },
                        child: const Text(
                          "FORGOT PASSWORD?",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    AppButton(
                      text: "Sign In",
                   onPressed: () async {

  final success =
      await ref
          .read(
            loginProvider.notifier,
          )
          .login(

        email:
            emailController.text
                .trim(),

        password:
            passwordController.text,
      );

  if (success && context.mounted) {

  final profile =
      await ref.read(
        profileProvider.future,
      );

  if (!context.mounted) {
    return;
  }

  if (profile == null) {

    context.go(
      '/editProfile',
    );

  } else {

    context.go('/main');
  }
}
},
                    ),

                    const SizedBox(height: 20),

                    /// CREATE ACCOUNT
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Don’t have an account?",
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                        TextButton(
                          onPressed: () {
                            context.pushNamed('signup');
                          },
                          child: const Text(
                            "Create Account",
                            style: TextStyle(color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// LOCK ICON + TEXT
                  const SecurityInfoRow(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
