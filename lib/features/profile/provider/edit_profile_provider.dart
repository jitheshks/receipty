import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:receipty/core/models/image_source_type.dart';

import 'package:receipty/core/services/image_handler_service.dart';

import 'package:receipty/core/services/supabase_service.dart';

import 'package:receipty/features/profile/models/edit_profile_state.dart';

import 'package:receipty/features/profile/models/profile_model.dart';

import 'package:receipty/features/profile/services/profile_service.dart';
import 'package:receipty/features/profile/provider/profile_provider.dart';

final editProfileProvider =
    NotifierProvider<
      EditProfileNotifier,
      EditProfileState
    >(
      EditProfileNotifier.new,
    );

class EditProfileNotifier
    extends Notifier<EditProfileState> {

  final ProfileService
      _profileService =
          ProfileService();

  @override
  EditProfileState build() {

    return EditProfileState(

      selectedDate:
          DateTime.now(),
    );
  }

  /// CHANGE DATE
  void changeDate(
    DateTime date,
  ) {

    state = state.copyWith(
      selectedDate: date,
    );
  }

  /// PICK PROFILE IMAGE
  Future<void> pickProfileImage(
    ImageSourceType source,
  ) async {

    final image =
        await ImageHandlerService()
            .pickAndCropImage(
      source,
    );

    /// USER CANCELLED
    if (image == null) {
      return;
    }

    /// UPDATE STATE
    state = state.copyWith(
      profileImage: image,
    );
  }

  /// SAVE PROFILE
  /// SAVE PROFILE
Future<bool> saveProfile({

  required String name,

  required String email,

  required String profession,

  required String bio,
}) async {

  try {

    final user =
        SupabaseService
            .client
            .auth
            .currentUser;

    if (user == null) {
      return false;
    }

    String? avatarUrl;

    /// IMAGE EXISTS
    if (state.profileImage != null) {

      avatarUrl =
          await _profileService
              .uploadProfileImage(

        imageFile:
            state.profileImage!,
      );
    }

    final profile =
        ProfileModel(

      id: user.id,

      name: name,

      email: email,

      avatarUrl: avatarUrl,

      profession:
          profession,

      bio: bio,

      dob:
          state.selectedDate,
    );
final existingProfile =
    await _profileService
        .getProfile();

if (existingProfile == null) {

  await _profileService
      .createProfile(

    profile: profile,
  );

} else {

  await _profileService
      .updateProfile(

    profile: profile,
  );
  /// REFRESH PROFILE
  ref.invalidate(
  profileProvider,
);
}

    return true;

  } catch (e) {

    return false;
  }
}
}

/// FULL NAME CONTROLLER
final fullNameControllerProvider =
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

/// EMAIL CONTROLLER
final emailControllerProvider =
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

/// PROFESSION CONTROLLER
final professionControllerProvider =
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

/// BIO CONTROLLER
final bioControllerProvider =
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