import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:receipty/common/models/receipt_model.dart';
import 'package:receipty/core/utils/currency_formatter.dart';
import '../../../core/theme/colors.dart';
import 'package:receipty/common/models/category_extensions.dart';
class RecentReceiptCard extends StatelessWidget {
  final ReceiptModel receipt;

  const RecentReceiptCard({
    super.key,
    required this.receipt,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: Colors.black.withOpacity(0.03),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [

          /// IMAGE
ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: receipt.receiptImage.isEmpty

      ? Container(
          width: 56,
          height: 56,
          color: Colors.grey.shade300,
        )

      : Image.network(

          receipt.receiptImage,

          width: 56,

          height: 56,

          fit: BoxFit.cover,

          errorBuilder:
              (context, error, stackTrace) {

            return Container(
              width: 56,
              height: 56,
              color: Colors.grey.shade300,
            );
          },
        ),
),
          const SizedBox(width: 14),

          /// TITLE + DATE
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
             receipt.merchantName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 4),

             Text(

  DateFormat(
    'dd MMM yyyy',
  ).format(
 receipt.expenseDate,
  ),),



                
              ],
            ),
          ),

          const SizedBox(width: 12),

          /// AMOUNT + CHIP
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [

Text(
  CurrencyFormatter
      .indianCurrency
      .format(
        receipt.amount,
      )
      .replaceFirst(
        '₹',
        '₹ ',
      ),
  style: const TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  ),
),
              const SizedBox(height: 8),

              /// CATEGORY CHIP
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: receipt.category.backgroundColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: receipt.category.iconColor,
                        shape: BoxShape.circle,
                      ),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      receipt.category.title.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: receipt.category.iconColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}