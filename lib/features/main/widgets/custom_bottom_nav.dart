import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import 'nav_item.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
borderRadius: const BorderRadius.only(
  topLeft: Radius.circular(24),
  topRight: Radius.circular(24),
),        border: Border.all(color: AppColors.progressTrack),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [

          /// HOME
          NavItem(
            icon: Icons.home_outlined,
            label: "HOME",
            isActive: currentIndex == 0,
            onTap: () => onTap(0),
          ),

          /// ADD
          NavItem(
            icon: Icons.add_circle_outline,
            label: "ADD",
            isActive: currentIndex == 1,
            onTap: () => onTap(1),
          ),

          /// PROFILE
          NavItem(
            icon: Icons.person_outline,
            label: "PROFILE",
            isActive: currentIndex == 2,
            onTap: () => onTap(2),
          ),
        ],
      ),
    );
  }
}