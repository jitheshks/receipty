import 'package:flutter/material.dart';

import 'package:receipty/core/theme/colors.dart';

class AppSnackbar {

  static void show({

    required BuildContext context,

    required String message,

    bool isError = false,
  }) {

    ScaffoldMessenger.of(context)
        .showSnackBar(

      SnackBar(

        content: Text(

          message,

          style: const TextStyle(
            color: Colors.white,
          ),
        ),

        backgroundColor:

            isError
                ? AppColors.danger
                : AppColors.primary,

        behavior:
            SnackBarBehavior.floating,

        margin:
            const EdgeInsets.all(16),

        shape: RoundedRectangleBorder(

          borderRadius:
              BorderRadius.circular(14),
        ),
      ),
    );
  }
}