import 'package:receipty/common/models/expense_category.dart';

class CategoryTotal {

  final ExpenseCategory category;

  final double totalAmount;

  const CategoryTotal({
    required this.category,
    required this.totalAmount,
  });
}