import 'dart:io';

import 'package:path/path.dart';
import 'package:receipty/core/services/supabase_service.dart';
import 'package:receipty/common/models/receipt_model.dart';

class ReceiptService {
  /// CREATE RECEIPT
  Future<void> createReceipt({required ReceiptModel receipt}) async {
    await SupabaseService.client.from('receipts').insert(receipt.toMap());
  }

  /// UPLOAD RECEIPT IMAGE
  Future<String> uploadReceiptImage({required File imageFile}) async {
    final user = SupabaseService.client.auth.currentUser;

    if (user == null) {
      throw Exception('User not logged in');
    }

    final fileName =
        '${user.id}_${DateTime.now().millisecondsSinceEpoch}${extension(imageFile.path)}';

    await SupabaseService.client.storage
        .from('receipt-images')
        .upload(fileName, imageFile);

    final imageUrl = SupabaseService.client.storage
        .from('receipt-images')
        .getPublicUrl(fileName);

    return imageUrl;
  }

  /// UPDATE RECEIPT
  Future<void> updateReceipt({required ReceiptModel receipt}) async {
    await SupabaseService.client
        .from('receipts')
        .update(receipt.toMap())
        .eq('id', receipt.id!);
  }

  /// DELETE RECEIPT
  Future<void> deleteReceipt({required String receiptId}) async {
    await SupabaseService.client.from('receipts').delete().eq('id', receiptId);
  }

  /// GET ALL RECEIPTS
  Future<List<ReceiptModel>> getReceipts() async {
    final response = await SupabaseService.client
        .from('receipts')
        .select()
        .order('expense_date', ascending: false);

    return response.map<ReceiptModel>((receipt) {
      return ReceiptModel.fromMap(receipt);
    }).toList();
  }
}
