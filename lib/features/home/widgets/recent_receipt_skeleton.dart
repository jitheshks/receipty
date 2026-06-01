import 'package:flutter/material.dart';

import 'package:receipty/common/models/expense_category.dart';
import 'package:receipty/common/models/receipt_model.dart';
import 'package:receipty/common/widgets/app_skeletonizer.dart';


import 'package:receipty/features/home/widgets/recent_receipt_card.dart';

class RecentReceiptSkeleton
    extends StatelessWidget {

  const RecentReceiptSkeleton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return AppSkeletonizer(

      enabled: true,

      child: RecentReceiptCard(

        receipt: ReceiptModel(

          id: '1',

          userId: '1',

          merchantName:
              'Loading Receipt',

          expenseDate:
              DateTime.now(),

          amount: 9999,

     receiptImage: '',

          category:
              ExpenseCategory.food,

          notes: '',
        ),
      ),
    );
  }
}