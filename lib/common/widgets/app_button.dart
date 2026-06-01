import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

class AppButton extends StatelessWidget {

  final String text;

  final VoidCallback? onPressed;

  final IconData? leftIcon;

  final IconData? rightIcon;

  final Color? backgroundColor;

  final Color? textColor;

  final Color? borderColor;

  const AppButton({
    super.key,

    required this.text,

    required this.onPressed,

    this.leftIcon,

    this.rightIcon,

    this.backgroundColor,

    this.textColor,

    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      decoration: BoxDecoration(

        borderRadius:
            BorderRadius.circular(12),

        boxShadow: [

          BoxShadow(

            color:
              Colors.black.withValues(alpha: 0.10),

            blurRadius: 20,

            offset:
                const Offset(0, 10),
          ),
        ],
      ),

      child: ElevatedButton(

        onPressed: onPressed,

        style: ElevatedButton.styleFrom(

          backgroundColor:

              backgroundColor ??
              AppColors.primary,

          padding:
              const EdgeInsets.symmetric(
            vertical: 16,
          ),

          elevation: 0,

          shape:
              RoundedRectangleBorder(

            borderRadius:
                BorderRadius.circular(
              12,
            ),

            side: BorderSide(

              color:
                  borderColor ??
                  Colors.transparent,
            ),
          ),
        ),

        child: Row(

          mainAxisAlignment:
              MainAxisAlignment.center,

          mainAxisSize:
              MainAxisSize.min,

          children: [

            /// LEFT ICON
            if (leftIcon != null) ...[

              Icon(

                leftIcon,

                color:
                    textColor ??
                    Colors.white,
              ),

              const SizedBox(width: 8),
            ],

            /// TEXT
            Text(

              text,

              style: TextStyle(

                fontSize: 16,

                fontWeight:
                    FontWeight.w700,

                color:
                    textColor ??
                    Colors.white,
              ),
            ),

            /// RIGHT ICON
            if (rightIcon != null) ...[

              const SizedBox(width: 8),

              Icon(

                rightIcon,

                color:
                    textColor ??
                    Colors.white,
              ),
            ],
          ],
        ),
      ),
    );
  }
}