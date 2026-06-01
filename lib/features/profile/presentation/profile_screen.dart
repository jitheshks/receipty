import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:receipty/common/widgets/app_button.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/features/auth/services/auth_service.dart';
import 'package:receipty/features/profile/widgets/profile_section_card.dart';
import 'package:receipty/features/profile/widgets/profile_setting_tile.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          /// ACCOUNT DETAILS
          ProfileSectionCard(
            title: "ACCOUNT DETAILS",

            children: [
              ProfileSettingTile(
                icon: Icons.person_outline_rounded,

                title: "Edit Profile",

                subtitle: "Name, Bio, Experience",

                onTap: () {

    context.pushNamed(
      'editProfile',
    );
  },
              ),

              const SizedBox(height: 18),

              ProfileSettingTile(
                icon: Icons.lock_outline_rounded,

                title: "Change Password",

                subtitle: "Keep your account secure",

  onTap: () {

    context.pushNamed(
      'changePassword',
    );
  },              ),
            ],
          ),

          const SizedBox(height: 20),

          /// PREFERENCES
          ProfileSectionCard(
            title: "PREFERENCES",

            children: [
              ProfileSettingTile(
                icon: Icons.notifications_none_rounded,

                title: "Notifications",

                subtitle: "Manage alerts and reminders",

                onTap: () {},
              ),

              const SizedBox(height: 18),

              ProfileSettingTile(
                icon: Icons.security_rounded,

                title: "Privacy & Security",

                subtitle: "Control your account privacy",

                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 28),

          /// LOGOUT BUTTON
          AppButton(
            text: "Logout",

            leftIcon: Icons.logout_rounded,

            backgroundColor: AppColors.inputFill,

            textColor: AppColors.primary,

            borderColor: AppColors.inputBorder,

            onPressed: () async {
              await AuthService().logout();

              if (!context.mounted) {
                return;
              }

              context.go('/login');
            },
          ),

          const SizedBox(height: 14),

          /// DEACTIVATE BUTTON
          AppButton(
            text: "Deactivate Account",

            leftIcon: Icons.delete_outline,

            backgroundColor: AppColors.dangerLight,

            textColor: AppColors.danger,

            borderColor: AppColors.dangerBorder,

            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
