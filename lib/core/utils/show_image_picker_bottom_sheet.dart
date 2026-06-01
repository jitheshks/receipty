import 'package:flutter/material.dart';

import 'package:receipty/common/widgets/image_source_bottom_sheet.dart';
import 'package:receipty/core/models/image_source_type.dart';

Future<void> showImagePickerBottomSheet({

  required BuildContext context,

  required String title,

  required String cameraSubtitle,

  required String gallerySubtitle,

  required Function(
    ImageSourceType source,
  ) onSelected,
}) {

  return showModalBottomSheet(

    context: context,

    backgroundColor:
        Colors.transparent,

    builder: (_) {

      return ImageSourceBottomSheet(

        title: title,

        cameraSubtitle:
            cameraSubtitle,

        gallerySubtitle:
            gallerySubtitle,

        onSelected:
            onSelected,
      );
    },
  );
}