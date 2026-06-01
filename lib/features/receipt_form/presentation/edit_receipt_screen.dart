import 'package:flutter/material.dart';
import 'package:receipty/common/models/receipt_model.dart';
import 'package:receipty/features/receipt_form/presentation/receipt_form_screen.dart';

class EditReceiptScreen extends StatelessWidget {
  final ReceiptModel receipt;

  const EditReceiptScreen({
    super.key,
    required this.receipt,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: SafeArea(
        child: AddReceiptScreen(
          receipt: receipt,
        ),
      ),
    );
  }
}