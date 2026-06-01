import 'package:flutter/material.dart';
import 'package:receipty/common/models/category_extensions.dart';
import 'package:receipty/common/models/expense_category.dart';
import 'package:receipty/common/widgets/form_field_container.dart';
import 'package:receipty/core/theme/colors.dart';

class CategoryDropdown extends StatelessWidget {
  final ExpenseCategory? value;
  final ValueChanged<ExpenseCategory?> onChanged;

  const CategoryDropdown({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// LABEL
        const Text(
          "CATEGORY",
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
            color: AppColors.textSecondary,
          ),
        ),

        const SizedBox(height: 8),

        /// DROPDOWN
        FormFieldContainer(
          child: DropdownButtonHideUnderline(
            child: DropdownButton<ExpenseCategory>(
              value: value,
          
              isExpanded: true,
            alignment: Alignment.centerLeft,
              borderRadius: BorderRadius.circular(16),
          
              dropdownColor: Colors.white,
          
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: AppColors.textMuted,
              ),
          
              items: ExpenseCategory.values.map((category) {
                return DropdownMenuItem(
                  value: category,
          
                  child: Row(
                    children: [
          
                      /// ICON BOX
                      Container(
                        width: 32,
                        height: 32,
          
                        decoration: BoxDecoration(
                          color: category.backgroundColor,
                          borderRadius:
                              BorderRadius.circular(10),
                        ),
          
                        child: Icon(
                          category.icon,
                          size: 18,
                          color: category.iconColor,
                        ),
                      ),
          
                      const SizedBox(width: 12),
          
                      /// TITLE
                      Text(
                        category.title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
          
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}