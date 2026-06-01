import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:receipty/common/widgets/app_button.dart';
import 'package:receipty/common/widgets/app_logo.dart';
import 'package:receipty/common/widgets/app_snackbar.dart';
import 'package:receipty/common/widgets/app_text_field.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/features/auth/provider/signup_provider.dart';

class SignupScreen extends ConsumerWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {


final signupState =
    ref.watch(signupProvider);  
    
    
    final nameController =
    ref.watch(
      signupNameControllerProvider,
    );

final emailController =
    ref.watch(
      signupEmailControllerProvider,
    );

final passwordController =
    ref.watch(
      signupPasswordControllerProvider,
    );
      return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 10),

              /// LOGO
              const AppLogo(),

              const SizedBox(height: 13),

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
                "Create your account and start tracking your expenses.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 22),

              /// FORM CARD
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.inputFill),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// HEADER
                    const Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      "Start managing your expenses with ease.",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// FULL NAME
                     AppTextField(label: "FULL NAME", hint: "John Doe",controller: nameController,),

                    const SizedBox(height: 18),

                    /// EMAIL
                     AppTextField(
                      label: "EMAIL ADDRESS",
                      hint: "name@company.com",
                      controller: emailController,
                    ),

                    const SizedBox(height: 18),

                    /// PASSWORD
                    AppTextField(
                      label: "PASSWORD",
                      hint: "••••••••",
isPassword:
    signupState.obscurePassword,                      suffixIcon: IconButton(
                        onPressed: () {
                          ref
                              .read(signupProvider.notifier)
                              .togglePasswordVisibility();
                        },

                        icon: Icon(
signupState.obscurePassword                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),
                      ),

                      controller: passwordController,
                    ),

                    const SizedBox(height: 20),

                    /// BUTTON
                AppButton(

  text:
      signupState.isLoading
          ? "Creating..."
          : "Create Account", onPressed: () async {


final success =
    await ref
        .read(
          signupProvider.notifier,
        )
        .signup(

      name:
          nameController.text
              .trim(),

      email:
          emailController.text
              .trim(),

      password:
          passwordController.text,
    );

if (success && context.mounted) {

  context.push(

    '/otp',

    extra:
        emailController.text
            .trim(),
  );

} else if (context.mounted) {

  AppSnackbar.show(

    context: context,

    message:
        signupState.errorMessage ??
        'Signup failed',

    isError: true,
  );
}   




    }),

                    const SizedBox(height: 18),

                    /// LOGIN LINK
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Already have an account?",
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                        TextButton(
                          onPressed: () {
                            context.pop();
                          },
                          child: const Text(
                            "Log in",
                            style: TextStyle(color: AppColors.primary),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
