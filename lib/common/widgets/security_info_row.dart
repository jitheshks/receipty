import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

class SecurityInfoRow extends StatelessWidget {
  const SecurityInfoRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        /// LOCK
        Row(
          children: const [
            Icon(Icons.lock_outline, size: 18, color: AppColors.textMuted),
            SizedBox(width: 6),
            Text(
              "SECURE ENCRYPTION",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text("•", style: TextStyle(color: AppColors.textMuted)),
        ),

        /// PRIVACY
        Row(
          children: const [
            Icon(Icons.verified_user_outlined,
                size: 18, color: AppColors.textMuted),
            SizedBox(width: 6),
            Text(
              "DATA PRIVACY",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textMuted,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ],
    );
  }
}