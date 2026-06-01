import 'dart:io';

import 'package:flutter/material.dart';
import 'package:receipty/core/theme/colors.dart';

class AppAvatar extends StatelessWidget {

  final double radius;

  /// FOR SUPABASE / NETWORK IMAGE
  final String? imageUrl;

  /// FOR LOCAL PICKED IMAGE
  final File? imageFile;

  final double borderWidth;

  final Color borderColor;

  const AppAvatar({
    super.key,

    required this.radius,

    this.imageUrl,

    this.imageFile,

    this.borderWidth = 0,

    this.borderColor =
        Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {

    final bool hasNetworkImage =

        imageUrl != null &&
        imageUrl!.isNotEmpty;

    final bool hasFileImage =
        imageFile != null;

    return Container(

      padding:
          EdgeInsets.all(
        borderWidth,
      ),

      decoration: BoxDecoration(

        shape:
            BoxShape.circle,

        border: Border.all(

          color: borderColor,

          width: borderWidth,
        ),
      ),

      child: CircleAvatar(

        radius: radius,

        backgroundColor:
            AppColors.inputFill,

        backgroundImage:

            /// LOCAL FILE IMAGE
            hasFileImage

                ? FileImage(
                    imageFile!,
                  )

                /// NETWORK IMAGE
                : hasNetworkImage

                    ? NetworkImage(
                        imageUrl!,
                      )

                    : null,

        child:

            hasFileImage ||
                    hasNetworkImage

                ? null

                : Icon(

                    Icons.person_rounded,

                    size:
                        radius * 0.55,

                    color:
                        AppColors
                            .textMuted,
                  ),
      ),
    );
  }
}


