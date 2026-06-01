import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:receipty/core/utils/app_logger.dart';

import 'package:receipty/features/profile/models/profile_model.dart';

import 'package:receipty/features/profile/services/profile_service.dart';

final profileProvider =
    FutureProvider.autoDispose<
        ProfileModel?>(

  (ref) async {

    try {

      final profileService =
          ProfileService();

      return await profileService
          .getProfile();

    } catch (e, stackTrace) {

      AppLogger.error(
        e,
        stackTrace,
      );

      return null;
    }
  },
);