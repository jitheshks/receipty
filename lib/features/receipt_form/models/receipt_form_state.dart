import 'dart:io';

import 'package:receipty/common/models/expense_category.dart';

class ReceiptFormState {
  final ExpenseCategory category;

  final File? image;

  final bool loading;

  final DateTime selectedDate;

  /// USED TO PREVENT EDIT MODE
  /// INITIALIZATION FROM RUNNING
  /// MULTIPLE TIMES
  final bool initialized;

  const ReceiptFormState({
    required this.category,
    required this.selectedDate,
    this.image,
    this.loading = false,
    this.initialized = false,
  });

  ReceiptFormState copyWith({
    ExpenseCategory? category,
    File? image,
    bool? loading,
    DateTime? selectedDate,
    bool? initialized,
  }) {
    return ReceiptFormState(
      category: category ?? this.category,

      image: image ?? this.image,

      loading: loading ?? this.loading,

      selectedDate:
          selectedDate ?? this.selectedDate,

      initialized:
          initialized ?? this.initialized,
    );
  }
}