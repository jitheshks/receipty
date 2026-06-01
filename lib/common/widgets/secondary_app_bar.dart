import 'package:flutter/material.dart';

import 'package:receipty/core/theme/colors.dart';

import 'package:receipty/core/theme/text_styles.dart';

class SecondaryAppBar extends StatelessWidget
    implements PreferredSizeWidget {

  final String title;

  const SecondaryAppBar({
    super.key,
    required this.title,
  });

  @override
  Size get preferredSize =>
      const Size.fromHeight(
        kToolbarHeight,
      );

  @override
  Widget build(BuildContext context) {

    return AppBar(

      backgroundColor:
          AppColors.card,

      scrolledUnderElevation: 0,

      centerTitle: false,

      leading: IconButton(

        onPressed: () {

          Navigator.pop(
            context,
          );
        },

        icon: const Icon(
          Icons.arrow_back_rounded,
          color:
              AppColors.textPrimary,
        ),
      ),

      title: Text(
        title,
        style:
            AppTextStyles.appBarTitle,
      ),
    );
  }
}