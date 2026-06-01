import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:receipty/common/widgets/app_button.dart';
import 'package:receipty/common/widgets/app_snackbar.dart';
import 'package:receipty/common/widgets/app_text_field.dart';
import 'package:receipty/common/widgets/secondary_app_bar.dart';

import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/core/utils/app_validators.dart';
import 'package:receipty/features/auth/presentation/widgets/auth_header_section.dart';
import 'package:receipty/features/auth/presentation/widgets/password_rules_section.dart';

import 'package:receipty/features/auth/provider/change_password_provider.dart';

class ChangePasswordScreen extends ConsumerWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final changePasswordState = ref.watch(changePasswordProvider);

    final currentPasswordController = ref.watch(
      currentPasswordControllerProvider,
    );

    final newPasswordController = ref.watch(newPasswordControllerProvider);

    final confirmPasswordController = ref.watch(
      confirmPasswordControllerProvider,
    );

    return Scaffold(
      backgroundColor: AppColors.scaffold,

      appBar: const SecondaryAppBar(title: 'Change Password'),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 8),

              /// HEADER ICON
        const AuthHeaderSection(

  icon:
      Icons.lock_outline_rounded,

  title:
      'Change Password',

  subtitle:
      'Create a strong new password to keep your account secure.',
),

              const SizedBox(height: 36),

              /// CURRENT PASSWORD
              AppTextField(
                label: 'CURRENT PASSWORD',

                hint: 'Enter current password',

                validator: AppValidators.password,

                controller: currentPasswordController,

                isPassword: changePasswordState.obscureCurrentPassword,

                suffixIcon: IconButton(
                  onPressed: () {
                    ref
                        .read(changePasswordProvider.notifier)
                        .toggleCurrentPassword();
                  },

                  icon: Icon(
                    changePasswordState.obscureCurrentPassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,

                    color: AppColors.textMuted,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              /// NEW PASSWORD
              /// NEW PASSWORD
              AppTextField(
                label: 'NEW PASSWORD',

                hint: 'Create new password',

                validator: AppValidators.password,

                controller: newPasswordController,

                isPassword: changePasswordState.obscureNewPassword,

                suffixIcon: IconButton(
                  onPressed: () {
                    ref
                        .read(changePasswordProvider.notifier)
                        .toggleNewPassword();
                  },

                  icon: Icon(
                    changePasswordState.obscureNewPassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,

                    color: AppColors.textMuted,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              /// PASSWORD RULES
ValueListenableBuilder(

  valueListenable:
      newPasswordController,

  builder:
      (
        context,
        value,
        child,
      ) {

    return PasswordRulesSection(

      password:
          newPasswordController
              .text,
    );
  },
),              const SizedBox(height: 22),

              /// CONFIRM PASSWORD
              AppTextField(
                label: 'CONFIRM PASSWORD',

                hint: 'Repeat new password',

                validator: (_) {
                  return AppValidators.confirmPassword(
                    password: newPasswordController.text.trim(),

                    confirmPassword: confirmPasswordController.text.trim(),
                  );
                },

                controller: confirmPasswordController,

                isPassword: changePasswordState.obscureConfirmPassword,

                suffixIcon: IconButton(
                  onPressed: () {
                    ref
                        .read(changePasswordProvider.notifier)
                        .toggleConfirmPassword();
                  },

                  icon: Icon(
                    changePasswordState.obscureConfirmPassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,

                    color: AppColors.textMuted,
                  ),
                ),
              ),

              const SizedBox(height: 32),

            

              /// UPDATE BUTTON
              AppButton(
                text: 'Update Password',

                rightIcon: Icons.arrow_forward_rounded,

                onPressed: changePasswordState.isLoading
                    ? null
                    : () async {
                        final success = await ref
                            .read(changePasswordProvider.notifier)
                            .changePassword(
                              currentPassword: currentPasswordController.text
                                  .trim(),

                              newPassword: newPasswordController.text.trim(),

                              confirmPassword: confirmPasswordController.text
                                  .trim(),
                            );

                        if (!context.mounted) {
                          return;
                        }

                        if (success) {
                          AppSnackbar.show(
                            context: context,

                            message: 'Password updated successfully',
                          );

                          Navigator.pop(context);
                        } else {
                          AppSnackbar.show(
                            context: context,

                            message: 'Failed to update password',

                            isError: true,
                          );
                        }
                      },
              ),


           
            ],
          ),
        ),
      ),
    );
  }
}
