import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

class OtpInput extends StatelessWidget {

  final List<TextEditingController>
      controllers;

  final List<FocusNode>
      focusNodes;

  final Function(
    String value,
    int index,
  ) onChanged;

  const OtpInput({
    super.key,
    required this.controllers,
    required this.focusNodes,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,

      children: List.generate(
        controllers.length,
        (index) {

          return SizedBox(
            width: 48,

            child: TextField(
              controller:
                  controllers[index],

              focusNode:
                  focusNodes[index],

              keyboardType:
                  TextInputType.number,

              textAlign: TextAlign.center,

              maxLength: 1,

              style: const TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.w600,
              ),

              decoration: InputDecoration(
                counterText: "",

                filled: true,

                fillColor:
                    AppColors.inputFill,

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
                  ),
                ),
              ),

              onChanged: (value) {

                onChanged(
                  value,
                  index,
                );
              },
            ),
          );
        },
      ),
    );
  }
}