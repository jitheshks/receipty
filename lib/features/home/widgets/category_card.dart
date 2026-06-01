import 'package:flutter/material.dart';
import 'package:receipty/features/home/widgets/currency_symbol.dart';
import '../../../core/theme/colors.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final String amount;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;

  const CategoryCard({
    super.key,
    required this.title,
    required this.amount,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),

        /// subtle border instead of heavy shadow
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

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// ICON BOX
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),

SizedBox(height: 15,),
          /// TITLE
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 4),

          /// AMOUNT
         Row(
  children: [

    const CurrencySymbol(

      color:
          AppColors.textPrimary,

      size: 16,
    ),

    Expanded(
      child: Text(

        amount,

        maxLines: 1,

        overflow:
            TextOverflow.ellipsis,

        style: const TextStyle(
          fontSize: 18,
          fontWeight:
              FontWeight.w700,

          color:
              AppColors.textPrimary,
        ),
      ),
    ),
  ],
),
        ],
      ),
    );
  }
}