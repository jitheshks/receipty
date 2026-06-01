import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppSkeletonizer
    extends StatelessWidget {

  final bool enabled;

  final Widget child;

  const AppSkeletonizer({
    super.key,
    required this.enabled,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {

    return Skeletonizer(

      enabled: enabled,

      effect: const ShimmerEffect(

        duration:
            Duration(
          milliseconds: 1200,
        ),
      ),

      child: child,
    );
  }
}