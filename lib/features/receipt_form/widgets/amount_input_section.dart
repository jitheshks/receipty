import 'package:flutter/material.dart';
import 'package:receipty/features/home/widgets/currency_symbol.dart';
import 'package:receipty/core/theme/colors.dart';

class AmountInputSection
    extends StatelessWidget {

  const AmountInputSection({
    super.key,  required this.controller,
  });
final TextEditingController controller;
  @override
  Widget build(BuildContext context) {

    return Container(

      width: double.infinity,

      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color:
            const Color(0xFFE1E8E2),

        borderRadius:
            BorderRadius.circular(
          20,
        ),

        border: Border.all(
          color:
              AppColors.primary
                  .withOpacity(0.1),
        ),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          const Text(
            "TOTAL AMOUNT",

            style: TextStyle(
              fontSize: 11,

              fontWeight:
                  FontWeight.w700,

              letterSpacing: 0.8,

              color:
                  AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [

              const CurrencySymbol(

                color:
                    AppColors.success,

                size: 36,

                fontWeight:
                    FontWeight.w700,
              ),


              Expanded(
                child: TextField(
                  controller: controller,

                  keyboardType:
                      TextInputType.number,

                  decoration:
                      const InputDecoration
                          .collapsed(

                    hintText: "0.00",
                  ),

                  style: const TextStyle(

                    fontSize: 36,

                    fontWeight:
                        FontWeight.w800,

                    color:
                        AppColors.primary,

                    letterSpacing: -1,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}