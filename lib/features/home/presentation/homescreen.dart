import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:receipty/common/models/category_extensions.dart';
import 'package:receipty/features/home/service/home_service.dart';
import 'package:receipty/features/home/widgets/category_card.dart';
import 'package:receipty/common/widgets/empty_receipt_state.dart';
import 'package:receipty/features/home/widgets/category_skeleton_list.dart';
import 'package:receipty/features/home/widgets/expense_card.dart';
import 'package:receipty/features/home/widgets/recent_receipt_card.dart';
import 'package:receipty/core/theme/colors.dart';
import 'package:receipty/core/utils/currency_formatter.dart';
import 'package:receipty/features/home/provider/home_provider.dart';
import 'package:receipty/features/home/widgets/recent_receipt_skeleton_list.dart';
import 'package:receipty/features/profile/provider/profile_provider.dart';
import 'package:receipty/features/receipt_form/presentation/edit_receipt_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);

    final receiptsAsync = ref.watch(homeProvider);

    final today = DateFormat('EEEE, MMMM d').format(DateTime.now());
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// DATE
          Text(
            today.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 6),

          /// GREETING
          profile.when(
            data: (user) {
              return Text(
                'Hello, ${user?.name ?? 'User'} 👋',

                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,

                  color: AppColors.textPrimary,
                ),
              );
            },

            loading: () {
              return const SizedBox(height: 30);
            },

            error: (_, _) {
              return const Text(
                'Hello, User 👋',

                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,

                  color: AppColors.textPrimary,
                ),
              );
            },
          ),
          const SizedBox(height: 22),

          /// EXPENSE CARD
          receiptsAsync.when(
            data: (receipts) {
              return ExpenseCard(
                amount: CurrencyFormatter.indianCurrency
                    .format(
                      receipts.fold(0.0, (sum, item) {
                        return sum + item.amount;
                      }),
                    )
                    .replaceFirst('₹', ''),
                receipts: receipts.length,
              );
            },

            loading: () {
              return const SizedBox(height: 180);
            },

            error: (_, _) {
              return const SizedBox();
            },
          ),

          const SizedBox(height: 30),

          receiptsAsync.when(
            data: (receipts) {
              final recentReceipts = receipts.take(5).toList();

              final categories = HomeService().buildCategoryTotals(receipts);

              if (receipts.isEmpty) {
                return const Column(
                  children: [SizedBox(height: 40), EmptyReceiptState()],
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// CATEGORY TITLE
                  const Text(
                    "Categories",

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,

                      color: AppColors.textPrimary,
                    ),
                  ),

                  const SizedBox(height: 16),

                  /// CATEGORY LIST
                  SizedBox(
                    height: 140,

                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,

                      itemCount: categories.length,

                      separatorBuilder: (_, _) => const SizedBox(width: 14),

                      itemBuilder: (context, index) {
                        final category = categories[index];

                        return CategoryCard(
                          title: category.category.title,

                          amount: category.totalAmount.toStringAsFixed(0),

                          icon: category.category.icon,

                          iconColor: category.category.iconColor,

                          backgroundColor: category.category.backgroundColor,
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// RECENT RECEIPTS HEADER
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      const Text(
                        "Recent Receipts",

                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,

                          color: AppColors.textPrimary,
                        ),
                      ),

                      TextButton(
                        onPressed: () {},

                        child: const Text(
                          "VIEW ALL",

                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,

                            letterSpacing: 0.8,

                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  /// RECEIPTS LIST
                  ListView.separated(
                    itemCount: recentReceipts.length,

                    shrinkWrap: true,

                    physics: const NeverScrollableScrollPhysics(),

                    separatorBuilder: (_, _) => const SizedBox(height: 14),

                    itemBuilder: (context, index) {
                      final receipt = recentReceipts[index];

                      return GestureDetector(
                       onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          EditReceiptScreen(
        receipt: receipt,
      ),
    ),
  );
},
                        child: RecentReceiptCard(receipt: receipt),
                      );
                    },
                  ),

                  const SizedBox(height: 24),
                ],
              );
            },
            loading: () {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  /// CATEGORY TITLE
                  const Text("Categories"),

                  SizedBox(height: 16),

                  /// CATEGORY SKELETONS
                  const CategorySkeletonList(),

                  SizedBox(height: 20),

                  /// RECENT RECEIPTS TITLE
                  const Text("Recent Receipts"),

                  SizedBox(height: 18),

                  /// RECEIPT SKELETONS
                  const RecentReceiptSkeletonList(count: 5),
                ],
              );
            },

            error: (_, _) {
              return const EmptyReceiptState();
            },
          ),
        ],
      ),
    );
  }
}
