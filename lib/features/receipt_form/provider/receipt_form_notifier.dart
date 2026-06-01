import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:receipty/common/models/expense_category.dart';
import 'package:receipty/common/models/receipt_model.dart';
import 'package:receipty/core/models/image_source_type.dart';
import 'package:receipty/core/services/image_handler_service.dart';
import 'package:receipty/core/services/supabase_service.dart';
import 'package:receipty/core/utils/app_logger.dart';
import 'package:receipty/features/receipt_form/models/receipt_form_state.dart';
import 'package:receipty/features/receipt_form/services/receipt_service.dart';

class ReceiptFormNotifier extends Notifier<ReceiptFormState> {
  final ReceiptService _receiptService = ReceiptService();

  @override
  ReceiptFormState build() {
    return ReceiptFormState(
      category: ExpenseCategory.food,

      selectedDate: DateTime.now(),
    );
  }

  /// CHANGE CATEGORY
  void changeCategory(ExpenseCategory category) {
    state = state.copyWith(category: category);
  }

  /// CHANGE DATE
  void changeDate(DateTime date) {
    state = state.copyWith(selectedDate: date);
  }

  /// INITIALIZE EDIT MODE
  void initializeEditMode(ReceiptModel receipt) {
    if (state.initialized) {
      return;
    }

    state = state.copyWith(
      category: receipt.category,
      selectedDate: receipt.expenseDate,
      initialized: true,
    );
  }

  /// PICK RECEIPT IMAGE
  Future<void> pickReceiptImage(ImageSourceType source) async {
    final image = await ImageHandlerService().pickAndCropImage(source);

    /// USER CANCELLED
    if (image == null) {
      return;
    }

    /// UPDATE STATE
    state = state.copyWith(image: image);
  }

  /// SAVE RECEIPT
  Future<void> saveReceipt({
    required String merchantName,

    required String amount,

    required String notes,
  }) async {
    try {
      state = state.copyWith(loading: true);

      final user = SupabaseService.client.auth.currentUser;

      if (user == null) {
        throw Exception('User not logged in');
      }

      if (merchantName.trim().isEmpty) {
        throw Exception('Merchant name is required');
      }

      if (amount.trim().isEmpty) {
        throw Exception('Amount is required');
      }
      String imageUrl = '';

      if (state.image != null) {
        imageUrl = await _receiptService.uploadReceiptImage(
          imageFile: state.image!,
        );
      }
      final receipt = ReceiptModel(
        id: null,

        userId: user.id,

        merchantName: merchantName,

        expenseDate: state.selectedDate,

        amount: double.parse(amount),

        receiptImage: imageUrl,
        category: state.category,

        notes: notes,
      );

      await _receiptService.createReceipt(receipt: receipt);

      state = state.copyWith(loading: false);

      AppLogger.info('Receipt saved successfully');
    } catch (e, stackTrace) {
      state = state.copyWith(loading: false);

      AppLogger.error(e, stackTrace);

      rethrow;
    }
  }

Future<void> updateReceipt({
  required ReceiptModel originalReceipt,
  required String merchantName,
  required String amount,
  required String notes,
}) async {
  try {
    state = state.copyWith(
      loading: true,
    );

    String imageUrl =
        originalReceipt.receiptImage;

    /// USER PICKED A NEW IMAGE
    if (state.image != null) {
      imageUrl = await _receiptService
          .uploadReceiptImage(
        imageFile: state.image!,
      );
    }

    final updatedReceipt =
        ReceiptModel(
      id: originalReceipt.id,

      userId: originalReceipt.userId,

      merchantName: merchantName,

      expenseDate: state.selectedDate,

      amount: double.parse(amount),

      receiptImage: imageUrl,

      category: state.category,

      notes: notes,
    );

    await _receiptService.updateReceipt(
      receipt: updatedReceipt,
    );

  } catch (e, stackTrace) {

    AppLogger.error(
      e,
      stackTrace,
    );

    rethrow;

  } finally {

    state = state.copyWith(
      loading: false,
    );
  }
}


  Future<void> deleteReceipt({required String receiptId}) async {
    try {
      state = state.copyWith(loading: true);

      await _receiptService.deleteReceipt(receiptId: receiptId);
    } catch (e, stackTrace) {
      AppLogger.error(e, stackTrace);

      rethrow;
    } finally {
      state = state.copyWith(loading: false);
    }
  }
}

/// RECEIPT FORM STATE PROVIDER
final receiptFormProvider =
    NotifierProvider<ReceiptFormNotifier, ReceiptFormState>(
      ReceiptFormNotifier.new,
    );

/// MERCHANT NAME CONTROLLER
final merchantNameControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController();

  ref.onDispose(controller.dispose);

  return controller;
});

/// AMOUNT CONTROLLER
final amountControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController();

  ref.onDispose(controller.dispose);

  return controller;
});

/// NOTES CONTROLLER
final notesControllerProvider = Provider.autoDispose((ref) {
  final controller = TextEditingController();

  ref.onDispose(controller.dispose);

  return controller;
});
