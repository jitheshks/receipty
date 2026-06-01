import 'dart:io';

import 'package:path/path.dart';
import 'package:receipty/core/services/supabase_service.dart';

import 'package:receipty/features/profile/models/profile_model.dart';

class ProfileService {

  /// GET CURRENT PROFILE 
  Future<ProfileModel?> getProfile() async {

    final user =
        SupabaseService
            .client
            .auth
            .currentUser;

    if (user == null) {
      return null;
    }

    final response =
        await SupabaseService
            .client
            .from('profiles')
            .select()
            .eq('id', user.id)
            .maybeSingle();

    if (response == null) {
      return null;
    }

    return ProfileModel.fromMap(
      response,
    );
  }

  /// CREATE PROFILE
  Future<void> createProfile({

    required ProfileModel profile,
  }) async {

    await SupabaseService
        .client
        .from('profiles')
        .insert(
          profile.toMap(),
        );
  }

  /// UPDATE PROFILE
  Future<void> updateProfile({

    required ProfileModel profile,
  }) async {

    await SupabaseService
        .client
        .from('profiles')
        .update(
          profile.toMap(),
        )
        .eq(
          'id',
          profile.id,
        );
  }

  /// UPLOAD PROFILE IMAGE
Future<String> uploadProfileImage({

  required File imageFile,
}) async {

  final user =
      SupabaseService
          .client
          .auth
          .currentUser;

  if (user == null) {

    throw Exception(
      'User not logged in',
    );
  }

  final fileName =

      '${user.id}_${DateTime.now().millisecondsSinceEpoch}${extension(imageFile.path)}';

  /// STORAGE PATH
  final path =
      fileName;

  /// UPLOAD IMAGE
  await SupabaseService
      .client
      .storage
      .from('profile-images')
      .upload(
        path,
        imageFile,
      );

  /// GET PUBLIC URL
  final imageUrl =
      SupabaseService
          .client
          .storage
          .from('profile-images')
          .getPublicUrl(
            path,
          );

  return imageUrl;
}
}


