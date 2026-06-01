import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:receipty/common/widgets/app_logo.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/core/theme/text_styles.dart';
import 'package:receipty/core/utils/app_logger.dart';
import 'package:receipty/features/splash/controller/splash_controller.dart';


class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context , WidgetRef ref) {

  final splashState = ref.watch(splashProvider);

    splashState.when(
      data: (route) {
        Future.microtask(() {
switch (route) {

  case SplashRoute.login:

    context.go('/login');
    break;

  case SplashRoute.editProfile:

    context.go('/editProfile');
    break;

  case SplashRoute.main:

    context.go('/main');
    break;
}        });
      },
      loading: () {},
   error: (error, stackTrace) {

  AppLogger.error(
    error,
    stackTrace,
  );

  Future.microtask(() {

    context.go('/login');
  });
},
    );


    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// LOGO BOX
        AppLogo(),

            const SizedBox(height: 24),

            /// APP NAME
            const Text(
              "Receipty",
              style: AppTextStyles.appName,
            ),

            const SizedBox(height: 8),

            /// TAGLINE
            const Text(
              "Track. Store. Understand your expenses.",
              textAlign: TextAlign.center,
              style: AppTextStyles.tagline,
            ),

            const SizedBox(height: 32),

            /// LOADING TEXT
            const Text(
              "INITIALIZING LEDGER",
              style: AppTextStyles.loading,
            ),

            const SizedBox(height: 12),

            /// PROGRESS BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 80),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  minHeight: 6,
                  backgroundColor: AppColors.progressTrack,
                  valueColor: const AlwaysStoppedAnimation(
                    AppColors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}