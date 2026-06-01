import 'package:flutter/material.dart';
import 'package:receipty/common/widgets/app_avatar.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/core/theme/text_styles.dart';

class CustomAppBar extends StatelessWidget
    implements PreferredSizeWidget {

  final String title;
  final String? imageUrl;
  final VoidCallback? onNotificationTap;
  final bool showNotification;

  const CustomAppBar({
    super.key,
    required this.title,
    this.imageUrl,
    this.onNotificationTap,
    this.showNotification = true,
  });

  @override
  Size get preferredSize =>
      const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.card,
scrolledUnderElevation: 0,

      automaticallyImplyLeading: false,

      titleSpacing: 16,

      title: Row(
        children: [

          /// AVATAR
      AppAvatar(
  radius: 18,
  imageUrl: imageUrl,
),

          const SizedBox(width: 10),

          /// TITLE
          Text(
            title,
            style: AppTextStyles.appBarTitle,
          ),
        ],
      ),

      actions: [

        if (showNotification)
          IconButton(
            onPressed: onNotificationTap,

            icon: const Icon(
              Icons.notifications_none_rounded,
              color: AppColors.textSlate,
            ),
          ),
      ],
    );
  }
}