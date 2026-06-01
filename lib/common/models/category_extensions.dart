import 'package:flutter/material.dart';
import 'package:receipty/common/models/expense_category.dart';
import 'package:receipty/core/theme/colors.dart';

extension ExpenseCategoryExtension on ExpenseCategory {

  String get title {
    switch (this) {
      case ExpenseCategory.food:
        return "Food";

      case ExpenseCategory.travel:
        return "Travel";

      case ExpenseCategory.shopping:
        return "Shopping";

      case ExpenseCategory.fuel:
        return "Fuel";

      case ExpenseCategory.education:
        return "Education";

      case ExpenseCategory.books:
        return "Books";

      case ExpenseCategory.health:
        return "Health";

      case ExpenseCategory.bills:
        return "Bills";

      case ExpenseCategory.entertainment:
        return "Entertainment";

        case ExpenseCategory.dining:
  return "Dining";

      case ExpenseCategory.others:
        return "Others";
    }
  }

  IconData get icon {
    switch (this) {
      case ExpenseCategory.food:
        return Icons.fastfood_rounded;

      case ExpenseCategory.travel:
        return Icons.flight_takeoff_rounded;

      case ExpenseCategory.shopping:
        return Icons.shopping_bag_rounded;

      case ExpenseCategory.fuel:
        return Icons.local_gas_station_rounded;

      case ExpenseCategory.education:
        return Icons.school_rounded;

      case ExpenseCategory.books:
        return Icons.menu_book_rounded;

      case ExpenseCategory.health:
        return Icons.favorite_rounded;

      case ExpenseCategory.bills:
        return Icons.receipt_long_rounded;

      case ExpenseCategory.entertainment:
        return Icons.movie_rounded;
case ExpenseCategory.dining:
  return Icons.restaurant_rounded;
      case ExpenseCategory.others:
        return Icons.category_rounded;
    }
  }

  Color get iconColor {
    switch (this) {
      case ExpenseCategory.food:
        return AppColors.foodIcon;

      case ExpenseCategory.travel:
        return AppColors.travelIcon;

      case ExpenseCategory.shopping:
        return AppColors.shoppingIcon;

      case ExpenseCategory.fuel:
        return AppColors.fuelIcon;

      case ExpenseCategory.education:
        return AppColors.educationIcon;

      case ExpenseCategory.books:
        return AppColors.booksIcon;

      case ExpenseCategory.health:
        return AppColors.healthIcon;

      case ExpenseCategory.bills:
        return AppColors.billsIcon;

      case ExpenseCategory.entertainment:
        return AppColors.entertainmentIcon;

        case ExpenseCategory.dining:
  return AppColors.foodIcon;

      case ExpenseCategory.others:
        return AppColors.othersIcon;
    }
  }

  Color get backgroundColor {
    switch (this) {
      case ExpenseCategory.food:
        return AppColors.foodBg;

      case ExpenseCategory.travel:
        return AppColors.travelBg;

      case ExpenseCategory.shopping:
        return AppColors.shoppingBg;

      case ExpenseCategory.fuel:
        return AppColors.fuelBg;

      case ExpenseCategory.education:
        return AppColors.educationBg;

      case ExpenseCategory.books:
        return AppColors.booksBg;

      case ExpenseCategory.health:
        return AppColors.healthBg;

      case ExpenseCategory.bills:
        return AppColors.billsBg;

      case ExpenseCategory.entertainment:
        return AppColors.entertainmentBg;

        case ExpenseCategory.dining:
  return AppColors.foodBg;

      case ExpenseCategory.others:
        return AppColors.othersBg;
    }
  }
}