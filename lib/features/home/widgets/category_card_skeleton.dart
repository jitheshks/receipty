import 'package:flutter/material.dart';
import 'package:receipty/common/widgets/app_skeletonizer.dart';
import 'package:receipty/features/home/widgets/category_card.dart';
import 'package:receipty/core/theme/colors.dart';

class CategoryCardSkeleton
    extends StatelessWidget {

  const CategoryCardSkeleton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return AppSkeletonizer(

      enabled: true,

      child: const CategoryCard(

        title: 'Food',

        amount: '9999',

        icon: Icons.fastfood_rounded,

        iconColor:
            AppColors.foodIcon,

        backgroundColor:
            AppColors.foodBg,
      ),
    );
  }
}