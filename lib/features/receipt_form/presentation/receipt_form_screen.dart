import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipty/common/models/receipt_model.dart';
import 'package:receipty/common/widgets/app_button.dart';
import 'package:receipty/common/widgets/app_snackbar.dart';
import 'package:receipty/common/widgets/app_text_field.dart';
import 'package:receipty/common/widgets/category_dropdown.dart';
import 'package:receipty/common/widgets/date_picker_field.dart';
import 'package:receipty/core/router/app_router.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/core/utils/show_image_picker_bottom_sheet.dart';
import 'package:receipty/features/home/provider/home_provider.dart';
import 'package:receipty/features/main/providers/bottom_nav_provider.dart';
import 'package:receipty/features/receipt_form/provider/receipt_form_notifier.dart';
import 'package:receipty/features/receipt_form/widgets/amount_input_section.dart';
import 'package:receipty/features/receipt_form/widgets/receipt_upload_section.dart';

class AddReceiptScreen extends ConsumerWidget {
  const AddReceiptScreen({super.key, this.receipt});
  final ReceiptModel? receipt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isEditing = receipt != null;
    final addReceiptState = ref.watch(receiptFormProvider);

    final merchantNameController = ref.watch(merchantNameControllerProvider);

    final amountController = ref.watch(amountControllerProvider);

    final notesController = ref.watch(notesControllerProvider);if (
  isEditing &&
  !addReceiptState.initialized
) {
  WidgetsBinding.instance
      .addPostFrameCallback((_) {

    merchantNameController.text =
        receipt!.merchantName;

    amountController.text =
        receipt!.amount.toString();

    notesController.text =
        receipt!.notes;

    ref
        .read(
          receiptFormProvider.notifier,
        )
        .initializeEditMode(
          receipt!,
        );
  });
}

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TITLE
          Text(
            isEditing ? "Edit Receipt" : "Add Receipt",
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 8),

          /// SUBTITLE
          Text(
            isEditing
                ? "Update your receipt details."
                : "Capture and categorize your expenses.",
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 18),
ReceiptUploadSection(
  image: addReceiptState.image,

  imageUrl: isEditing
      ? receipt?.receiptImage
      : null,

  onTap: () {
              showImagePickerBottomSheet(
                context: context,

                title: "Add Receipt",

                cameraSubtitle: "Scan paper receipt instantly",

                gallerySubtitle: "Choose an existing image or PDF",

                onSelected: (source) {
                  ref
                      .read(receiptFormProvider.notifier)
                      .pickReceiptImage(source);
                },
              );
            },
          ),
          const SizedBox(height: 20),

          /// TOTAL AMOUNT
          AmountInputSection(controller: amountController),

          const SizedBox(height: 24),

          /// MERCHANT NAME
          AppTextField(
            label: "MERCHANT NAME",
            hint: "e.g. Starbucks",

            controller: merchantNameController,

            prefixIcon: Icons.storefront_outlined,
          ),

          const SizedBox(height: 20),

          /// DATE + CATEGORY
          Row(
            children: [
              /// DATE
              Expanded(
                child: DatePickerField(
                  selectedDate: addReceiptState.selectedDate,

                  onDateSelected: (date) {
                    ref.read(receiptFormProvider.notifier).changeDate(date);
                  },
                ),
              ),

              const SizedBox(width: 14),

              /// CATEGORY
              Expanded(
                child: CategoryDropdown(
                  value: addReceiptState.category,
                  onChanged: (value) {
                    ref
                        .read(receiptFormProvider.notifier)
                        .changeCategory(value!);
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// NOTES
          AppTextField(
            label: "NOTES",
            hint: "Add a quick note...",

            controller: notesController,

            minLines: 3,
            maxLines: 3,
            maxLength: 110,
          ),

          const SizedBox(height: 24),

          /// BUTTON
          AppButton(
            text: addReceiptState.loading
                ? "Saving..."
                : isEditing
                ? "Update Receipt"
                : "Save Receipt",
            leftIcon: Icons.check_circle_outline,
            onPressed: addReceiptState.loading
                ? null
                : () async {
                    try {
                    if (isEditing) {

  await ref
      .read(
        receiptFormProvider.notifier,
      )
      .updateReceipt(
        originalReceipt: receipt!,

        merchantName:
            merchantNameController.text,

        amount:
            amountController.text,

        notes:
            notesController.text,
      );

} else {

  await ref
      .read(
        receiptFormProvider.notifier,
      )
      .saveReceipt(
        merchantName:
            merchantNameController.text,

        amount:
            amountController.text,

        notes:
            notesController.text,
      );
}

                          /// REFRESH HOME DATA
ref.invalidate(
  homeProvider,
);


                      if (context.mounted) {
                        AppSnackbar.show(
                          context: context,

                          message: 'Receipt saved successfully',
                        );

                        await Future.delayed(const Duration(milliseconds: 800));

                        ref.read(bottomNavProvider.notifier).changeIndex(0);
                      }
                    } catch (_) {
                      if (context.mounted) {
                        AppSnackbar.show(
                          context: context,

                          message: 'Failed to save receipt',

                          isError: true,
                        );
                      }
                    }
                  },
          ),
          if (isEditing) ...[
            const SizedBox(height: 14),
AppButton(
  text: "Delete Receipt",
  
backgroundColor: AppColors.danger,
  leftIcon: Icons.delete_outline,

  onPressed: () async {

    final confirmed =
        await showDialog<bool>(
      context: context,

      builder: (context) {

        return AlertDialog(

          title: const Text(
            'Delete Receipt',
          ),

          content: const Text(
            'This action cannot be undone.',
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },

              child: const Text(
                'Cancel',
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },

              child: const Text(
                'Delete',
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    try {

      /// DELETE RECEIPT
      await ref
          .read(
            receiptFormProvider.notifier,
          )
          .deleteReceipt(
            receiptId: receipt!.id!,
          );

      /// REFRESH HOME DATA
      ref.invalidate(
        homeProvider,
      );

      if (!context.mounted) {
        return;
      }

      /// SUCCESS SNACKBAR
      AppSnackbar.show(
        context: context,
        message:
            "Receipt deleted successfully",
      );

      /// NAVIGATE TO HOME
      AppRouter.router.goNamed(
        'main',
      );

    } catch (_) {

      if (!context.mounted) {
        return;
      }

      AppSnackbar.show(
        context: context,
        message:
            "Failed to delete receipt",
        isError: true,
      );
    }
  },
),        ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
