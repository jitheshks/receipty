import 'package:flutter/material.dart';

import 'package:receipty/core/theme/colors.dart';

class AuthHeaderSection
    extends StatelessWidget {

  final IconData icon;

  final String title;

  final String subtitle;

  const AuthHeaderSection({
    super.key,

    required this.icon,

    required this.title,

    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {

    return Column(

      children: [

        /// ICON
        Container(

          width: 80,
          height: 80,

          decoration: const BoxDecoration(

            color:
                AppColors.inputFill,

            shape:
                BoxShape.circle,
          ),

          child: Icon(

            icon,

            size: 36,

            color:
                AppColors.primary,
          ),
        ),

        const SizedBox(height: 24),

        /// TITLE
        Text(

          title,

          style: const TextStyle(

            fontSize: 22,

            fontWeight:
                FontWeight.w700,

            color:
                AppColors.textPrimary,
          ),
        ),

        const SizedBox(height: 8),

        /// SUBTITLE
        Text(

          subtitle,

          textAlign:
              TextAlign.center,

          style: const TextStyle(

            fontSize: 14,

            color:
                AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}