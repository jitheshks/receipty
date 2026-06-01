import 'package:receipty/common/models/expense_category.dart';
import 'package:receipty/common/models/receipt_model.dart';

import 'package:receipty/core/services/supabase_service.dart';
import 'package:receipty/features/home/models/category_total.dart';

class HomeService {
  /// FETCH USER RECEIPTS
  Future<List<ReceiptModel>> fetchReceipts() async {
    final user = SupabaseService.client.auth.currentUser;

    if (user == null) {
      return [];
    }

    final response = await SupabaseService.client
        .from('receipts')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false);

    return response.map<ReceiptModel>((receipt) {
      return ReceiptModel.fromMap(receipt);
    }).toList();
  }

  List<CategoryTotal> buildCategoryTotals(List<ReceiptModel> receipts) {
    final totals = <ExpenseCategory, double>{};

    for (final receipt in receipts) {
      totals.update(
        receipt.category,

        (value) => value + receipt.amount,

        ifAbsent: () => receipt.amount,
      );
    }

    final categories = totals.entries
        .where((entry) => entry.value > 0)
        .map(
          (entry) =>
              CategoryTotal(category: entry.key, totalAmount: entry.value),
        )
        .toList();

    categories.sort((a, b) => b.totalAmount.compareTo(a.totalAmount));

    return categories;
  }
}
