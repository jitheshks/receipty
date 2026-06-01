import 'package:flutter/material.dart';
import 'package:receipty/common/widgets/image_source_option_tile.dart';
import 'package:receipty/core/models/image_source_type.dart';
import 'package:receipty/core/theme/colors.dart';



class ImageSourceBottomSheet
    extends StatelessWidget {

  final String title;

  final String cameraSubtitle;

  final String gallerySubtitle;

  final Function(
    ImageSourceType source,
  ) onSelected;

  const ImageSourceBottomSheet({
    super.key,

    required this.title,

    required this.cameraSubtitle,

    required this.gallerySubtitle,

    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {

    final options = [

      {
        "type": ImageSourceType.camera,

        "icon":
            Icons.camera_alt_rounded,

        "title":
            "Take Photo",

        "subtitle":
            cameraSubtitle,

        "backgroundColor":
            AppColors.primary,

        "iconColor":
            AppColors.textLight,
      },

      {
        "type": ImageSourceType.gallery,

        "icon":
            Icons.photo_library_rounded,

        "title":
            "Upload from Gallery",

        "subtitle":
            gallerySubtitle,

        "backgroundColor":
            const Color(
          0xFFECFDF5,
        ),

        "iconColor":
            AppColors.primary,
      },
    ];

    return Container(

      padding:
          const EdgeInsets.fromLTRB(
        24,
        12,
        24,
        32,
      ),

      decoration: const BoxDecoration(

        color:
            AppColors.card,

        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(
            24,
          ),
        ),
      ),

      child: Column(

        mainAxisSize:
            MainAxisSize.min,

        children: [

          /// HANDLE
          Container(

            width: 40,
            height: 4,

            decoration: BoxDecoration(

              color:
                  AppColors.inputBorder,

              borderRadius:
                  BorderRadius.circular(
                100,
              ),
            ),
          ),

          const SizedBox(height: 24),

          /// TITLE
          Text(

            title,

            style: const TextStyle(

              fontSize: 24,

              fontWeight:
                  FontWeight.w700,

              color:
                  AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 28),

          /// OPTIONS
          ...options.map(
            (item) {

              return Padding(

                padding:
                    const EdgeInsets.only(
                  bottom: 14,
                ),

                child:
                    ImageSourceOptionTile(

                  icon:
                      item["icon"]
                          as IconData,

                  title:
                      item["title"]
                          as String,

                  subtitle:
                      item["subtitle"]
                          as String,

                  iconBackgroundColor:
                      item["backgroundColor"]
                          as Color,

                  iconColor:
                      item["iconColor"]
                          as Color,

                  onTap: () {

                    Navigator.pop(
                      context,
                    );

                    onSelected(

                      item["type"]
                          as ImageSourceType,
                    );
                  },
                ),
              );
            },
          ),

          const SizedBox(height: 14),

          /// CANCEL
          GestureDetector(

            onTap: () {

              Navigator.pop(
                context,
              );
            },

            child: const Text(

              "Cancel",

              style: TextStyle(

                fontSize: 16,

                fontWeight:
                    FontWeight.w700,

                color:
                    Color(
                  0xFF374151,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}