import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipty/common/widgets/custom_app_bar.dart';
import 'package:receipty/features/main/widgets/custom_bottom_nav.dart';
import 'package:receipty/features/main/providers/bottom_nav_provider.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/features/profile/provider/profile_provider.dart';
import 'package:receipty/features/receipt_form/presentation/receipt_form_screen.dart';
import 'package:receipty/features/home/presentation/homescreen.dart';
import 'package:receipty/features/profile/presentation/profile_screen.dart';
class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {

    final currentIndex =
        ref.watch(bottomNavProvider);

        final profile =
    ref.watch(
      profileProvider,
    );

    final screens = [
      const HomeScreen(),
      const AddReceiptScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.scaffold,

    appBar: profile.when(

  data: (user) {

    return CustomAppBar(

      title: "Receipty",

      imageUrl:
          user?.avatarUrl,
    );
  },

  loading: () {

    return const CustomAppBar(
      title: "Receipty",
    );
  },

  error: (_, _) {

    return const CustomAppBar(
      title: "Receipty",
    );
  },
),

body: IndexedStack(
  index: currentIndex,
  children: screens,
),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,

        onTap: (index) {
         ref
    .read(
      bottomNavProvider.notifier,
    )
    .changeIndex(index);
        },
      ),
    );
  }
}