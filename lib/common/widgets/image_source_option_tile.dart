import 'package:flutter/material.dart';

import 'package:receipty/core/theme/colors.dart';

class ImageSourceOptionTile
    extends StatelessWidget {

  final IconData icon;

  final String title;

  final String subtitle;

  final Color iconBackgroundColor;

  final Color iconColor;

  final VoidCallback onTap;

  const ImageSourceOptionTile({
    super.key,

    required this.icon,

    required this.title,

    required this.subtitle,

    required this.iconBackgroundColor,

    required this.iconColor,

    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(

      onTap: onTap,

      borderRadius:
          BorderRadius.circular(
        16,
      ),

      child: Container(

        padding:
            const EdgeInsets.all(
          16,
        ),

        decoration: BoxDecoration(

          color:
              AppColors.scaffold,

          borderRadius:
              BorderRadius.circular(
            16,
          ),

          border: Border.all(

            color:
                const Color(
              0xFFF3F4F6,
            ),
          ),
        ),

        child: Row(
          children: [

            /// ICON BOX
            Container(

              width: 48,
              height: 48,

              decoration: BoxDecoration(

                color:
                    iconBackgroundColor,

                borderRadius:
                    BorderRadius.circular(
                  12,
                ),
              ),

              child: Icon(

                icon,

                color: iconColor,
              ),
            ),

            const SizedBox(width: 14),

            /// TEXTS
            Expanded(
              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  Text(

                    title,

                    style:
                        const TextStyle(

                      fontSize: 16,

                      fontWeight:
                          FontWeight.w700,

                      color:
                          AppColors
                              .textPrimary,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(

                    subtitle,

                    style:
                        const TextStyle(

                      fontSize: 13,

                      color:
                          AppColors
                              .textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}