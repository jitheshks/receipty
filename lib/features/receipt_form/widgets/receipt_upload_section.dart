import 'dart:io';

import 'package:flutter/material.dart';
import 'package:receipty/core/theme/colors.dart';

class ReceiptUploadSection
    extends StatelessWidget {

 final File? image;

final String? imageUrl;

final VoidCallback onTap;

  const ReceiptUploadSection({
  super.key,
  required this.image,
  required this.onTap,
  this.imageUrl,
});

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        width: double.infinity,

        padding:
            const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 15,
        ),

        decoration: BoxDecoration(

          color:
              const Color(0xFFF8FCF8),

          borderRadius:
              BorderRadius.circular(
            24,
          ),

          border: Border.all(

            color:
                AppColors.primary
                    .withValues(
              alpha: 0.25,
            ),

            width: 1.5,
          ),
        ),

      child: image != null

    /// NEWLY PICKED IMAGE
    ? ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.file(
          image!,
          height: 220,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      )

    /// EXISTING RECEIPT IMAGE
    : imageUrl != null &&
            imageUrl!.isNotEmpty

        ? ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              imageUrl!,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,

              errorBuilder:
                  (context, error, stackTrace) {

                return const Center(
                  child: Icon(
                    Icons.broken_image,
                  ),
                );
              },
            ),
          )

        /// EMPTY STATE
        : Column(
            children: [

              /// ICON CIRCLE
              Container(
                width: 55,
                height: 55,

                decoration: BoxDecoration(
                  color:
                      AppColors.primary
                          .withValues(
                    alpha: 0.12,
                  ),

                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.receipt_long_rounded,
                  size: 28,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 20),

              /// TITLE
              const Text(
                "Click to upload",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),

              const SizedBox(height: 8),

              /// SUBTITLE
              const Text(
                "Tap to snap a photo or select an image from your gallery",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 16),

              /// FOOTER TEXT
              Text(
                "YOUR RECEIPTS ORGANIZED AND SIMPLIFIED",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  color: AppColors.textMuted
                      .withValues(
                    alpha: 0.7,
                  ),
                ),
              ),
            ],
          ),
      ),
    );
  }
}