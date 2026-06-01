import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final double iconSize;
  final bool showShadow;

  const AppLogo({
    super.key,
    this.size = 80,
    this.iconSize = 35,
    this.showShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16),
        boxShadow: showShadow
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ]
            : [],
      ),
      child: Icon(
        Icons.receipt_long,
        color: Colors.white,
        size: iconSize,
      ),
    );
  }
}