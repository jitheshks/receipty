import 'package:flutter/material.dart';

import 'package:receipty/features/home/widgets/recent_receipt_skeleton.dart';

class RecentReceiptSkeletonList
    extends StatelessWidget {

  final int count;

  const RecentReceiptSkeletonList({
    super.key,
    this.count = 5,
  });

  @override
  Widget build(BuildContext context) {

    return ListView.separated(

      shrinkWrap: true,

      physics:
          const NeverScrollableScrollPhysics(),

      itemCount: count,

      separatorBuilder:
          (_, _) =>
              const SizedBox(
                height: 14,
              ),

      itemBuilder:
          (_, _) {

        return const
            RecentReceiptSkeleton();
      },
    );
  }
}