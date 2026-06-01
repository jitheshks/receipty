import 'package:flutter/material.dart';
import 'package:receipty/features/home/widgets/currency_symbol.dart';
import 'package:receipty/core/theme/colors.dart';

class ExpenseCard extends StatelessWidget {
  final String amount;
  final int receipts;

  const ExpenseCard({
    super.key,
    required this.amount,
    required this.receipts,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),

        /// Gradient
        gradient: const LinearGradient(
          colors: [
            AppColors.cardDarkStart,
            AppColors.cardDarkEnd,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        /// Shadow
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 25,
            offset: const Offset(0, 20),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// LABEL
          const Text(
            "TOTAL MONTHLY EXPENSE",
            style: TextStyle(
              color: AppColors.textSlate,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),

          const SizedBox(height: 12),

          /// AMOUNT
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
             const CurrencySymbol(

  color:
      AppColors.success,

  size: 42,

  fontWeight:
      FontWeight.w800,
),
              Text(
                amount,
                style: const TextStyle(
                  color: AppColors.textLight,
                  fontSize: 42,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

    if (receipts > 0)
  const SizedBox(height: 16),

          /// AVATAR + TEXT
    if (receipts > 0)

  Row(
    children: [

      /// Circles
      SizedBox(
        width: 80,
        height: 32,

        child: Stack(
          children: [
            _buildCircle(0),
            _buildCircle(20),
            _buildCircle(40),
          ],
        ),
      ),

      const SizedBox(width: 8),

      Text(
        "+$receipts receipts this week",

        style: const TextStyle(
          color:
              AppColors.textSlate,

          fontSize: 12,

          fontWeight:
              FontWeight.w600,
        ),
      ),
    ],
  ),
        ],
      ),
    );
  }

  Widget _buildCircle(double left) {
    return Positioned(
      left: left,
      child: Container(
        width: 32,
        height: 32,
        decoration: const BoxDecoration(
          color: Colors.grey,
          shape: BoxShape.circle,
          border: Border.fromBorderSide(
            BorderSide(color: AppColors.cardDarkStart, width: 2),
          ),
        ),
      ),
    );
  }
}