import 'dart:io';

import 'package:flutter/material.dart';

import 'package:receipty/common/widgets/app_avatar.dart';

import 'package:receipty/core/theme/colors.dart';

class ProfileAvatarSection
    extends StatelessWidget {

  final File? imageFile;

  final String? imageUrl;

  final VoidCallback? onEditTap;

  const ProfileAvatarSection({
    super.key,

    this.imageFile,

    this.imageUrl,

    this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onEditTap,

      child: Stack(
        clipBehavior: Clip.none,

        children: [

          /// AVATAR
          AppAvatar(

            radius: 42,

            imageFile: imageFile,

            imageUrl: imageUrl,

            borderWidth: 4,

            borderColor:
                AppColors.primary,
          ),

          /// EDIT BUTTON
          Positioned(

            right: -2,
            bottom: -2,

            child: Container(

              padding:
                  const EdgeInsets.all(8),

              decoration:
                  BoxDecoration(

                color:
                    AppColors.primary,

                shape:
                    BoxShape.circle,

                boxShadow: [

                  BoxShadow(

                    color:
                        Colors.black
                            .withValues(
                      alpha: 0.12,
                    ),

                    blurRadius: 10,

                    offset:
                        const Offset(
                      0,
                      4,
                    ),
                  ),
                ],
              ),

              child: const Icon(

                Icons.edit_rounded,

                size: 18,

                color:
                    Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}