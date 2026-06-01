import 'dart:io';

import 'package:receipty/core/models/image_source_type.dart';
import 'package:receipty/core/services/image_cropper_service.dart';
import 'package:receipty/core/services/image_picker_service.dart';

class ImageHandlerService {

  final ImagePickerService
      _pickerService =
          ImagePickerService();

  final ImageCropperService
      _cropperService =
          ImageCropperService();

  /// PICK + CROP IMAGE
  Future<File?> pickAndCropImage(
    ImageSourceType source,
  ) async {

    /// PICK IMAGE
    final image =

        source ==
                ImageSourceType.camera

            ? await _pickerService
                .pickFromCamera()

            : await _pickerService
                .pickFromGallery();

    /// USER CANCELLED
    if (image == null) {
      return null;
    }

    /// CROP IMAGE
    final croppedImage =
        await _cropperService
            .cropImage(
      image,
    );

    /// USER CANCELLED CROPPER
    if (croppedImage == null) {
      return null;
    }

    return croppedImage;
  }
}