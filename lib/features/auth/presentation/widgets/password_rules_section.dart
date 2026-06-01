import 'package:flutter/material.dart';

import 'package:receipty/core/theme/colors.dart';

import 'package:receipty/core/utils/password_validator.dart';

class PasswordRulesSection
    extends StatelessWidget {

  final String password;

  const PasswordRulesSection({
    super.key,

    required this.password,
  });

  @override
  Widget build(BuildContext context) {

    return Wrap(

      spacing: 10,
      runSpacing: 10,

      children: [

        _RuleChip(

          text: '8+ Characters',

          isValid:
              PasswordValidator
                  .hasMinLength(
            password,
          ),
        ),

        _RuleChip(

          text: '1 Number',

          isValid:
              PasswordValidator
                  .hasNumber(
            password,
          ),
        ),

        _RuleChip(

          text: '1 Symbol',

          isValid:
              PasswordValidator
                  .hasSymbol(
            password,
          ),
        ),
      ],
    );
  }
}

class _RuleChip
    extends StatelessWidget {

  final String text;

  final bool isValid;

  const _RuleChip({

    required this.text,

    required this.isValid,
  });

  @override
  Widget build(BuildContext context) {

    return AnimatedContainer(

      duration:
          const Duration(
        milliseconds: 220,
      ),

      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),

      decoration: BoxDecoration(

        color:

            isValid
                ? AppColors.primary
                : AppColors.inputFill,

        borderRadius:
            BorderRadius.circular(30),

        border: Border.all(

          color:

              isValid
                  ? AppColors.primary
                  : AppColors.inputBorder,
        ),
      ),

      child: Text(

        text,

        style: TextStyle(

          fontSize: 12,

          fontWeight:
              FontWeight.w600,

          color:

              isValid
                  ? Colors.white
                  : AppColors.textSecondary,
        ),
      ),
    );
  }
}