import 'package:flutter/material.dart';
import 'package:receipty/core/theme/colors.dart';

class FormFieldContainer
    extends StatelessWidget {

  final Widget child;

  const FormFieldContainer({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      height: 58,

      padding:
          const EdgeInsets.symmetric(
        horizontal: 16,
      ),

      decoration: BoxDecoration(

        color: AppColors.inputFill,

        borderRadius:
            BorderRadius.circular(
          12,
        ),

        border: Border.all(
          color:
              AppColors.inputBorder,
        ),
      ),

      child: child,
    );
  }
}
