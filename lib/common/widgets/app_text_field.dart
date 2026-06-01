import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

class AppTextField extends StatelessWidget {

  final String label;

  final String hint;

  final bool isPassword;

  final Widget? suffixIcon;

  final IconData? prefixIcon;

  final TextEditingController?
      controller;

  final TextInputType?
      keyboardType;

  final int maxLines;

  final int? minLines;

  final bool readOnly;

  final VoidCallback? onTap;

  final String? Function(String?)?
      validator;

final int? maxLength;
  const AppTextField({
    super.key,

    required this.label,

    required this.hint,

    this.isPassword = false,

    this.suffixIcon,

    this.prefixIcon,

    this.controller,

    this.keyboardType,

    this.maxLines = 1,

    this.minLines,
    this.maxLength,

    this.readOnly = false,

    this.onTap,

    this.validator,

  });

  @override
  Widget build(BuildContext context) {

    return Column(

      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        /// LABEL
        Text(
          label,

          style: const TextStyle(
            fontSize: 12,
            fontWeight:
                FontWeight.w700,

            color:
                AppColors.textSecondary,

            letterSpacing: 0.5,
          ),
        ),

        const SizedBox(height: 8),

        /// TEXT FIELD
        TextFormField(

          controller: controller,

          keyboardType:
              keyboardType,

          obscureText:
              isPassword,

          maxLines: maxLines,

          minLines: minLines,
          maxLength: maxLength,

          readOnly: readOnly,

          onTap: onTap,

          validator: validator,

          decoration: InputDecoration(

            hintText: hint,

            filled: true,

            fillColor:
                AppColors.inputFill,

            contentPadding:
                const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),

            prefixIcon:
                prefixIcon != null
                    ? Icon(
                        prefixIcon,

                        color:
                            AppColors
                                .textMuted,

                        size: 20,
                      )
                    : null,

            suffixIcon:
                suffixIcon,

            border:
                OutlineInputBorder(

              borderRadius:
                  BorderRadius.circular(
                12,
              ),

              borderSide:
                  const BorderSide(
                color:
                    AppColors.inputBorder,
              ),
            ),

            enabledBorder:
                OutlineInputBorder(

              borderRadius:
                  BorderRadius.circular(
                12,
              ),

              borderSide:
                  const BorderSide(
                color:
                    AppColors.inputBorder,
              ),
            ),

            focusedBorder:
                OutlineInputBorder(

              borderRadius:
                  BorderRadius.circular(
                12,
              ),

              borderSide:
                  const BorderSide(
                color:
                    AppColors.primary,
                width: 1.2,
              ),
            ),

            errorBorder:
                OutlineInputBorder(

              borderRadius:
                  BorderRadius.circular(
                12,
              ),

              borderSide:
                  const BorderSide(
                color: Colors.red,
              ),
            ),

            focusedErrorBorder:
                OutlineInputBorder(

              borderRadius:
                  BorderRadius.circular(
                12,
              ),

              borderSide:
                  const BorderSide(
                color: Colors.red,
                width: 1.2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}