import 'package:flutter/material.dart';
import 'package:receipty/core/theme/colors.dart';

class ProfileSettingTile
    extends StatelessWidget {

  final IconData icon;

  final String title;

  final String subtitle;

  final VoidCallback? onTap;

  const ProfileSettingTile({
    super.key,

    required this.icon,

    required this.title,

    required this.subtitle,

    this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(

      onTap: onTap,

      borderRadius:
          BorderRadius.circular(
        16,
      ),

      child: Padding(

        padding:
            const EdgeInsets.symmetric(
          vertical: 4,
        ),

        child: Row(
          children: [

            /// ICON BOX
            Container(

              width: 46,
              height: 46,

              decoration: BoxDecoration(

                color:
                    AppColors.inputFill,

                borderRadius:
                    BorderRadius.circular(
                  12,
                ),
              ),

              child: Icon(

                icon,

                color:
                    AppColors.primary,

                size: 22,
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
                          FontWeight.w600,

                      color:
                          AppColors
                              .textPrimary,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(

                    subtitle,

                    style:
                        const TextStyle(

                      fontSize: 12,

                      color:
                          AppColors
                              .textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            /// CHEVRON
            const Icon(

              Icons
                  .chevron_right_rounded,

              color:
                  AppColors.textSlate,
            ),
          ],
        ),
      ),
    );
  }
}