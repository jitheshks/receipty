import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:receipty/common/widgets/app_button.dart';
import 'package:receipty/common/widgets/app_snackbar.dart';
import 'package:receipty/common/widgets/app_text_field.dart';
import 'package:receipty/common/widgets/date_picker_field.dart';
import 'package:receipty/core/services/supabase_service.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/core/utils/show_image_picker_bottom_sheet.dart';
import 'package:receipty/features/profile/provider/edit_profile_provider.dart';
import 'package:receipty/features/profile/provider/profile_provider.dart';
import 'package:receipty/features/profile/widgets/profile_avatar_section.dart';

class EditProfileScreen extends ConsumerWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(editProfileProvider);
    final profile =
    ref.watch(
      profileProvider,
    );

    final fullNameController = ref.watch(fullNameControllerProvider);

    final emailController = ref.watch(emailControllerProvider);

    final professionController = ref.watch(professionControllerProvider);

    final bioController = ref.watch(bioControllerProvider);

    final user = SupabaseService.client.auth.currentUser;

    if (emailController.text.isEmpty) {
      emailController.text = user?.email ?? '';
    }

    if (fullNameController.text.isEmpty) {
      fullNameController.text = user?.userMetadata?['name'] ?? '';
    }

    return Scaffold(
      backgroundColor: AppColors.scaffold,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              /// PROFILE IMAGE
profile.when(

  data: (user) {

    return Center(
      child: Column(
        children: [

          ProfileAvatarSection(

            imageFile:
                profileState.profileImage,

            imageUrl:
                user?.avatarUrl,

            onEditTap: () {

              showImagePickerBottomSheet(

                context: context,

                title:
                    "Update Profile Photo",

                cameraSubtitle:
                    "Take a new profile picture",

                gallerySubtitle:
                    "Choose photo from gallery",

                onSelected:
                    ref
                        .read(
                          editProfileProvider
                              .notifier,
                        )
                        .pickProfileImage,
              );
            },
          ),

          const SizedBox(height: 10),

          const Text(
            "UPDATE PHOTO",

            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  },

  loading: () {

    return const SizedBox();
  },

  error: (_, __) {

    return const SizedBox();
  },
),

              const SizedBox(height: 22),

              /// FULL NAME
              AppTextField(
                label: "FULL NAME",
                hint: "Alexander Mitchell",
                controller: fullNameController,
              ),

              const SizedBox(height: 16),

              /// EMAIL
              AppTextField(
                controller: emailController,
                label: "EMAIL ADDRESS",

                hint: "alex.mitchell@example.com",

                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 16),

              /// DOB + PROFESSION
              Row(
                children: [
                  /// DOB
                  Flexible(
                    child: DatePickerField(
                      selectedDate: profileState.selectedDate,
                      firstDate: DateTime(DateTime.now().year - 100),

                      lastDate: DateTime.now(),

                      onDateSelected: (date) {
                        ref.read(editProfileProvider.notifier).changeDate(date);
                      },
                    ),
                  ),

                  const SizedBox(width: 10),

                  /// PROFESSION
                  Expanded(
                    flex: 2,
                    child: AppTextField(
                      label: "PROFESSION",
                      hint: "Financial Analyst",

                      controller: professionController,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// BIO
              AppTextField(
                label: "BIO",

                hint: "Tell about your self",

                minLines: 3,

                maxLines: 3,

                maxLength: 140,

                controller: bioController,
              ),

              const SizedBox(height: 14),

              /// SAVE BUTTON
              AppButton(
                text: "Save Changes",

                leftIcon: Icons.check_circle_outline,
                onPressed: () async {
                  final success = await ref
                      .read(editProfileProvider.notifier)
                      .saveProfile(
                        name: fullNameController.text.trim(),

                        email: emailController.text.trim(),

                        profession: professionController.text.trim(),

                        bio: bioController.text.trim(),
                      );

                  if (!context.mounted) {
                    return;
                  }

                  if (success) {
                    AppSnackbar.show(
                      context: context,

                      message: 'Profile created successfully',
                    );

                    context.go('/main');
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
