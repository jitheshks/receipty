import 'package:flutter/material.dart';

import 'package:receipty/features/home/widgets/category_card_skeleton.dart';

class CategorySkeletonList
    extends StatelessWidget {

  final int count;

  const CategorySkeletonList({
    super.key,
    this.count = 3,
  });

  @override
  Widget build(BuildContext context) {

    return SizedBox(

      height: 140,

      child: ListView.separated(

        scrollDirection:
            Axis.horizontal,

        shrinkWrap: true,

        itemCount: count,

        separatorBuilder:
            (_, _) =>
                const SizedBox(
                  width: 14,
                ),

        itemBuilder:
            (_, _) {

          return const
              CategoryCardSkeleton();
        },
      ),
    );
  }
}