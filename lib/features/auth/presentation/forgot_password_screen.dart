import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:receipty/common/widgets/app_button.dart';
import 'package:receipty/common/widgets/app_text_field.dart';
import 'package:receipty/common/widgets/security_info_row.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/features/auth/presentation/widgets/auth_header_section.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
              
                  /// ICON (center)
                const AuthHeaderSection(

  icon:
      Icons.lock_reset,

  title:
      'Forgot Password?',

  subtitle:
      "Enter the email address associated with your account and we'll send you a link to reset your password.",
),
              
                  const SizedBox(height: 24),
              
                  /// EMAIL FIELD
                  const AppTextField(
                    label: "EMAIL ADDRESS",
                    hint: "name@company.com",
                  ),
              
                  const SizedBox(height: 20),
              
                  /// BUTTON
                  AppButton(
                    text: "Send OTP",
                    onPressed: () {

context.pushNamed('otp');

                    },
                  ),
              
                  const SizedBox(height: 16),
              
                  /// BACK TO LOGIN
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
              
                  /// SECURITY ROW
                  const SecurityInfoRow(),
                ],
              ),
            ),
          ),
        );
  }),
    ),);
  }
}