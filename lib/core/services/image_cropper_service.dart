import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:receipty/core/theme/colors.dart';

class ImageCropperService {

  Future<File?> cropImage(
    File imageFile,
  ) async {

    final croppedFile =
        await ImageCropper()
            .cropImage(

      sourcePath:
          imageFile.path,

      compressQuality: 80,

      uiSettings: [

        AndroidUiSettings(

          toolbarTitle:
              'Crop Image',

          toolbarColor:
              AppColors.primary,

          toolbarWidgetColor:
              AppColors.textLight,

          backgroundColor:
              AppColors.scaffold,

          activeControlsWidgetColor:
              AppColors.primary,

          cropFrameColor:
              AppColors.primary,

          cropGridColor:
              AppColors.primary,

          statusBarColor:
              AppColors.primary,

          dimmedLayerColor:
              Colors.black54,

          lockAspectRatio:
              false,
        ),

        IOSUiSettings(

          title: 'Crop Image',
        ),
      ],
    );

    if (croppedFile == null) {
      return null;
    }

    return File(
      croppedFile.path,
    );
  }
}