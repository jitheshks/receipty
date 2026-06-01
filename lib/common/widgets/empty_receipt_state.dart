import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

class EmptyReceiptState extends StatelessWidget {
  const EmptyReceiptState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 40,
        horizontal: 24,
      ),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(24),

        border: Border.all(
          color: Colors.black.withOpacity(0.03),
        ),
      ),

      child: Column(
        children: [

          /// ICON
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.inputFill,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.receipt_long_rounded,
              size: 36,
              color: AppColors.textMuted,
            ),
          ),

          const SizedBox(height: 20),

          /// TITLE
          const Text(
            "No receipts yet",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 8),

          /// SUBTITLE
          const Text(
            "Start tracking your expenses by adding your first receipt.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              height: 1.5,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}