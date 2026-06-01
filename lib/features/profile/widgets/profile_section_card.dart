import 'package:flutter/material.dart';
import 'package:receipty/core/theme/colors.dart';

class ProfileSectionCard
    extends StatelessWidget {

  final String title;

  final List<Widget> children;

  const ProfileSectionCard({
    super.key,

    required this.title,

    required this.children,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color:
            AppColors.card,

        borderRadius:
            BorderRadius.circular(
          24,
        ),

        boxShadow: [

          BoxShadow(

            color:
                Colors.black.withValues(
              alpha: 0.05,
            ),

            blurRadius: 10,

            offset:
                const Offset(0, 4),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          /// TITLE
          Text(

            title,

            style: const TextStyle(

              fontSize: 12,

              fontWeight:
                  FontWeight.w700,

              letterSpacing: 1.2,

              color:
                  AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 20),

          ...children,
        ],
      ),
    );
  }
}