import 'package:flutter/material.dart';

class CurrencySymbol
    extends StatelessWidget {

  final Color color;

  final double size;

  final FontWeight fontWeight;

  const CurrencySymbol({
    super.key,

    required this.color,

    required this.size,

    this.fontWeight =
        FontWeight.w700,
  });

  @override
  Widget build(BuildContext context) {

    return Text(
      "₹ ",

      style: TextStyle(
        color: color,

        fontSize: size,

        fontWeight:
            fontWeight,
      ),
    );
  }
}