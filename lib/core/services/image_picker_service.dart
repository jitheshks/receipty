import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:receipty/core/services/permission_service.dart';

class ImagePickerService {

  final ImagePicker _picker =
      ImagePicker();

  final PermissionService
      _permissionService =
          PermissionService();

  /// PICK IMAGE FROM CAMERA
  Future<File?> pickFromCamera()
  async {

    final hasPermission =
        await _permissionService
            .requestCameraPermission();

    if (!hasPermission) {
      return null;
    }

    final pickedImage =
        await _picker.pickImage(

      source: ImageSource.camera,

      imageQuality: 80,
    );

    if (pickedImage == null) {
      return null;
    }

    return File(
      pickedImage.path,
    );
  }

  /// PICK IMAGE FROM GALLERY
  Future<File?> pickFromGallery()
  async {

    final hasPermission =
        await _permissionService
            .requestGalleryPermission();

    if (!hasPermission) {
      return null;
    }

    final pickedImage =
        await _picker.pickImage(

      source: ImageSource.gallery,

      imageQuality: 80,
    );

    if (pickedImage == null) {
      return null;
    }

    return File(
      pickedImage.path,
    );
  }
}