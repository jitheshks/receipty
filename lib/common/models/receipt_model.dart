import 'expense_category.dart';

class ReceiptModel {
  final String? id;

  final String userId;

  final String merchantName;

  final DateTime expenseDate;

  final double amount;

  final String receiptImage;

  final ExpenseCategory category;

  final String notes;

  ReceiptModel({
    this.id,

    required this.userId,

    required this.merchantName,

    required this.expenseDate,

    required this.amount,

    required this.receiptImage,

    required this.category,

    required this.notes,
  });

  /// FROM MAP
  factory ReceiptModel.fromMap(Map<String, dynamic> map) {
    return ReceiptModel(
      id: map['id'],

      userId: map['user_id'],

      merchantName: map['merchant_name'] ?? '',

      expenseDate: DateTime.parse(map['expense_date']),

      amount: (map['amount'] as num).toDouble(),

      receiptImage: map['receipt_image'] ?? '',

      category: ExpenseCategory.values.firstWhere((e) {
        return e.name == map['category'];
      }),

      notes: map['notes'] ?? '',
    );
  }

  /// TO MAP
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,

      'user_id': userId,

      'merchant_name': merchantName,

      'expense_date': expenseDate.toIso8601String(),

      'amount': amount,

      'receipt_image': receiptImage,

      'category': category.name,

      'notes': notes,
    };
  }
}
