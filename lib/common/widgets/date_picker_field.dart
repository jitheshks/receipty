import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:receipty/common/widgets/form_field_container.dart';
import 'package:receipty/core/theme/colors.dart';

class DatePickerField extends StatelessWidget {

  final DateTime selectedDate;

  final Function(DateTime date)
      onDateSelected;

      final DateTime firstDate;

final DateTime lastDate;

DatePickerField({
  super.key,

  required this.selectedDate,

  required this.onDateSelected,

  DateTime? firstDate,

  DateTime? lastDate,

})  : firstDate =
          firstDate ?? DateTime(2020),

      lastDate =
          lastDate ?? DateTime.now();



  Future<void> _pickDate(
    BuildContext context,
  ) async {

    final pickedDate =
        await showDatePicker(

      context: context,

      initialDate: selectedDate,

  firstDate: firstDate,

lastDate: lastDate,
      builder: (context, child) {

        return Theme(
          data: Theme.of(context).copyWith(

            colorScheme:
                const ColorScheme.light(
              primary:
                  AppColors.primary,
            ),

            datePickerTheme:
                DatePickerThemeData(

              backgroundColor:
                  Colors.white,

              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                  28,
                ),
              ),

              headerBackgroundColor:
                  Colors.white,

              headerForegroundColor:
                  AppColors.textPrimary,

              dayForegroundColor:
                  WidgetStateProperty.resolveWith(
                (states) {

                  if (states.contains(
                    WidgetState.selected,
                  )) {

                    return Colors.white;
                  }

                  return AppColors
                      .textPrimary;
                },
              ),

              todayForegroundColor:
                  WidgetStateProperty.all(
                AppColors.primary,
              ),

              todayBackgroundColor:
                  WidgetStateProperty.all(
                AppColors.primary
                    .withOpacity(0.12),
              ),

              dayBackgroundColor:
                  WidgetStateProperty.resolveWith(
                (states) {

                  if (states.contains(
                    WidgetState.selected,
                  )) {

                    return AppColors.primary;
                  }

                  return null;
                },
              ),
            ),
          ),

          child: child!,
        );
      },
    );

    if (pickedDate != null) {

      onDateSelected(
        pickedDate,
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        /// LABEL
        const Text(
          "DATE",

          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color:
                AppColors.textSecondary,
          ),
        ),

        const SizedBox(height: 8),

        /// FIELD
        GestureDetector(

          onTap: () {
            _pickDate(context);
          },

          child: FormFieldContainer(
            child: Row(
              children: [
            
                const Icon(
                  Icons
                      .calendar_today_outlined,
            
                  size: 16,
            
                  color:
                      AppColors.textMuted,
                ),
            
                const SizedBox(width: 6),
            
                Flexible(
                  child: Text(
                              
                    DateFormat(
                      "dd/MM/yy",                    ).format(
                      selectedDate,
                    ),
                              maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight:
                          FontWeight.w500,
                              
                      color:
                          AppColors.textPrimary,
                    ),
                  ),
                ),
            
             
              ],
            ),
          ),
        ),
      ],
    );
  }
}